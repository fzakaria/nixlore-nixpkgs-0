From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 10:55:54 +0000
Message-ID: <470883.rc2650714429@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2650714429
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,26 +16,51 @@ self: super:
>  let
>    inherit (neovimUtils) grammarToPlugin;
>  
> -  overrides = prev: {
> +  buildQueries =
> +    { language }:
> +    vimUtils.toVimPlugin (
> +      runCommand "nvim-treesitter-queries-${language}"

See https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2645084745


```suggestion
      runCommand "treesitter-queries-${language}"
```

```nix
nix-repl> vimPlugins.nvim-treesitter-parsers.nix
«derivation /nix/store/mb6j4dfrc8v2lj15a804qz0gcb2iwnrp-vimplugin-treesitter-grammar-nix.drv»

nix-repl> vimPlugins.nvim-treesitter-parsers.nix.associatedQuery
«derivation /nix/store/8283qff4zcvks2ci7b11111w3ns0ndxq-vimplugin-nvim-treesitter-queries-nix.drv»
```

If you really want to have that `nvim` prefix, you should also add it [here](https://github.com/NixOS/nixpkgs/blob/80dd00869767968ba3a95d374178e2f1d3f8cd93/pkgs/applications/editors/neovim/utils.nix#L244)
