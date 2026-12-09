# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
  PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
  for rc in ~/.bashrc.d/*; do
    if [ -f "$rc" ]; then
      . "$rc"
    fi
  done
fi
unset rc
alias winboot='sudo grub2-reboot osprober-efi-3444-E9E2 && systemctl reboot -i'

if [[ $- == *i* ]]; then
  fastfetch --config ~/.config/fastfetch/compact.jsonc
fi

# opencode
export PATH=/home/eli/.opencode/bin:$PATH

# Plain as the editor everywhere, like Omarchy (Neovim over SSH or in a TTY).
export EDITOR=plain VISUAL=plain SUDO_EDITOR=plain
