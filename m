From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Wed, 19 Aug 2026 05:36:27 +0000
Message-ID: <547258.rc3810320365@nixpkgs.nixlore.dev>
In-Reply-To: <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev> <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#discussion_r3810320365
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix
> @@ -5,16 +5,18 @@
> [...]
>  mkShell {
>    packages = [
>      nurl
> -    pythonWithPackages
> +    python3
> +    luaWithPackages
>    ];
> +  env.NVIM_TREESITTER = pkgs.vimPlugins.nvim-treesitter;

**nitpick (non-blocking):** drop the redundant `pkgs.`

This file opens with `with pkgs;` and every other reference here is bare.

```suggestion
  env.NVIM_TREESITTER = vimPlugins.nvim-treesitter;
```
