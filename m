From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: recommend using the script from master
Date: Tue, 30 Dec 2025 19:45:46 +0000
Message-ID: <475272.rc2653752526@nixpkgs.nixlore.dev>
In-Reply-To: <475272.rc2653567144@nixpkgs.nixlore.dev>
References: <475272@nixpkgs.nixlore.dev> <475272.rc2653567144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475272#discussion_r2653752526
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -146,12 +146,27 @@ vim-full.customize {
> [...]
> +Use the updater using this command, while you are in nixpkgs repository:
> +
> +```sh
> +nix-build -A vimPluginsUpdater
> +./result/bin/vim-plugins-updater ...
> +```
> +
> +You shouldn't use the updater script using `nix-shell`, as it may be an outdated version (and mostly it has). Keep reading for the usage instruction.

> instead of mentiong what not to do, it's best to mention what to do, aka "pulling master before the nix-build" a few lines earlier

I am not sure what you mean. The paragraph earlier says what the user should do (`Use the updater using this command, while you are in nixpkgs repository:`)

> `export NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz:$NIX_PATH"` might be better to make sure the user runs master

Couldn't make `alias vim-plugins-updater 'NIX_PATH=. nix-shell -p vimPluginsUpdater --run -- "vim-plugins-updater $@"'` to work with `--help` (it gave help for nix-shell and not the script). So I think I achieved a middle-ground using `alias vim-plugins-updater="$(nix-build -A vimPluginsUpdater)/bin/vim-plugins-updater"` (while assuming user is smart enough to run this in the nixpkgs directory)
