From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovim: symlink treesitter grammars in the wrapper
Date: Sun, 18 Jan 2026 13:50:02 +0000
Message-ID: <479049.rc2702428702@nixpkgs.nixlore.dev>
In-Reply-To: <479049.patch.eadca93f21c3@nixpkgs.nixlore.dev>
References: <479049@nixpkgs.nixlore.dev> <479049.patch.eadca93f21c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479049#discussion_r2702428702
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -200,12 +201,26 @@ let
> [...]
> +          allGrammars = allPluginsAndGrammarsPartitioned.right;
> +          allGrammarsSymlinked = symlinkJoin {
> +            name = "nvim-treesitter-grammars";
> +            paths = allGrammars;
> +          };
> +
> +          packdirStart = vimFarm "pack/${packageName}/start" "packdir-start" (
> +            if lib.length allGrammars > 0 then allPlugins ++ [ allGrammarsSymlinked ] else allPlugins

suggestion: this is a cleaner approach imo

```suggestion
            if allGrammars != [ ] then allPlugins ++ [ allGrammarsSymlinked ] else allPlugins
```
