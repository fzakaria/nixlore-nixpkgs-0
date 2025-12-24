From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 08:07:50 +0000
Message-ID: <470883.rc2645084745@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2645084745
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +15,53 @@ self: super:
>  let
>    inherit (neovimUtils) grammarToPlugin;
>  
> -  overrides = prev: {
> +  buildQueries =
> +    { language }:
> +    runCommand "nvim-treesitter-queries-${language}"

```suggestion
    runCommand "vimplugin-treesitter-query-${language}"
```

Mirrors [`grammarToPlugin`](https://github.com/NixOS/nixpkgs/blob/f828797a96d39386b0da37d91c8cacfa40c07788/pkgs/applications/editors/neovim/utils.nix#L244-L244), also [nix cats uses name for finding grammars](https://github.com/BirdeeHub/nixCats-nvim/blob/fe157e3ed69ed14b55ca81f597eac282caed58a2/builder/vim-pack-dir.nix#L27)
