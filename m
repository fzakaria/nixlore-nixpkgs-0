From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: recommend using the script from master
Date: Tue, 30 Dec 2025 18:08:32 +0000
Message-ID: <475272.rc2653567144@nixpkgs.nixlore.dev>
In-Reply-To: <475272.patch.bb3cbeeecdc8@nixpkgs.nixlore.dev>
References: <475272@nixpkgs.nixlore.dev> <475272.patch.bb3cbeeecdc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475272#discussion_r2653567144
X-GitHub-Login: teto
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

instead of mentiong what not to do, it's best to mention what to do, aka "pulling master before the nix-build" a few lines earlier. Or adjust the command to be `NIX_PATH=nixpkgs=. nix-shell -p vimPluginsUpdater . I am not sure that works though, I remember having issues with nix-shell ignoring my NIX_PATH sometimes.
