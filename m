From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh: Add option to have zsh-newuser-install script removed
Date: Sun, 27 Jul 2025 12:58:24 +0000
Message-ID: <428832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428832
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Feature Request

1. Remove or otherwise disable Zsh's `zsh-newuser-install` script, located at `/nix/store/share/zsh/<major>.<minor>/scripts/newuser`, by default.
2. Add an option `programs.zsh.require_user_config` (default: `false`) to allow overriding this behavior.

## Motivation

As [discussed on Discord](https://discourse.nixos.org/t/zsh-configuration-for-new-users-keeps-recurring/40123), an innocent installation and configuration of Zsh leads to unexpected consequences. In a system like NixOS, we don't expect to have manual one-time setup activities after installation. Zsh does this by default, though:
```
This is the Z Shell configuration function for new users,
zsh-newuser-install.
You are seeing this message because you have no zsh startup files
(the files .zshenv, .zprofile, .zshrc, .zlogin in the directory
~).  This function can help you with a few settings that should
make your use of the shell easier.

You can:

(q)  Quit and do nothing.  The function will be run again next time.

(0)  Exit, creating the file ~/.zshrc containing just a comment.
     That will prevent this function being run again.

(1)  Continue to the main menu.

--- Type one of the keys in parentheses --- 
```
This output comes from the `zsh-newuser-install` located at `/nix/store/share/zsh/<major>.<minor>/scripts/newuser`.

According to the [Zsh installation instructions](https://github.com/zsh-users/zsh/blob/master/INSTALL#L269-L297), section "AUTOMATIC NEW USER CONFIGURATION", this script is designed to be disabled when needed.

## Current Workarounds

The execution of the `zsh-newuser-install` script is typically disabled by creating a `.zshrc` file in (every) user's home directory, e.g. via
```nix
system.userActivationScripts.zshrc = "touch .zshrc";
```
or by overriding the function declaration, e.g. via
```nix
programs.zsh.shellInit = "zsh-newuser-install() { :; }";
```
While this fixes the symptoms, it's not an optimal solution because in both cases the related code is unnecessarily executed every single time the shell is invoked.

## Affected Sources

- [/pkgs/by-name/zs/zsh/package.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/zs/zsh/package.nix)
- [/nixos/modules/programs/zsh/zsh.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/zsh/zsh.nix)
- [nix-darwin/options/programs.zsh](https://mynixos.com/nix-darwin/options/programs.zsh)
- [home-manager/options/programs.zsh](https://mynixos.com/home-manager/options/programs.zsh)

## Maintainers

- @pSub
- @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428832
