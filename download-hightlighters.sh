#!/usr/bin/env bash

QUERY_DIR="${HOME}/.config/nvim/queries"
BASE_URL="https://raw.githubusercontent.com/nvim-treesitter/nvim-treesitter/refs/heads/main/runtime/queries/"
LANGUAGES=(ruby javascript css sass scss less markdown rdoc)

for lang in "${LANGUAGES[@]}"; do
  dir="${QUERY_DIR}/${lang}"
  mkdir -p "$dir"
  echo "==> $lang"
  for query in highlights injections locals; do
    url="${BASE_URL}/${lang}/${query}.scm"
    dest="${dir}/${query}.scm"
    if curl --silent --fail -L -o "$dest" "$url"; then
      echo "    ✓ ${query}.scm"
    else
      echo "    ✗ ${query}.scm (not found, skipping)"
      rm -f "$dest"
    fi
  done
done

echo "Done."
