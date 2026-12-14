#!/usr/bin/env bash

# Bootstrap a new Mac
cd "$(dirname "$0")" || exit 1

source ./macos.sh
brew bundle --no-upgrade || exit 1

# Never let ln follow an existing directory link and create a link inside it.
link_config() {
  local src="$PWD/$1" dest="$HOME/$2"
  if [[ -L "$dest" && "$dest" -ef "$src" ]]; then
    return 0
  fi
  if [[ -e "$dest" || -L "$dest" ]]; then
    echo "Skipping existing $dest" >&2
    return 1
  fi
  ln -s "$src" "$dest"
}

set -e
mkdir -p "$HOME/.vim/swap" "$HOME/.vim/backup" "$HOME/.gnupg" "$HOME/.config/nvim"

link_config .zprofile .zprofile
link_config .zshrc .zshrc
link_config .gitconfig .gitconfig
link_config .gitignore .gitignore
link_config .vimrc .vimrc
link_config .vim/colors .vim/colors
link_config config/nvim/init.vim .config/nvim/init.vim
link_config .gnupg/gpg-agent.conf .gnupg/gpg-agent.conf
link_config bat .config/bat
link_config ghostty .config/ghostty
link_config config/mise .config/mise
link_config delta/delta-two-theme.gitconfig .delta-two-theme.gitconfig

# Rebuild the bat cache after adding themes
bat cache --build
