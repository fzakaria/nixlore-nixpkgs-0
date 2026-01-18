From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovim: symlink treesitter grammars in the wrapper
Date: Sun, 18 Jan 2026 13:46:06 +0000
Message-ID: <479049.rc2702425809@nixpkgs.nixlore.dev>
In-Reply-To: <479049.patch.eadca93f21c3@nixpkgs.nixlore.dev>
References: <479049@nixpkgs.nixlore.dev> <479049.patch.eadca93f21c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479049#discussion_r2702425809
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -200,12 +201,26 @@ let
> [...]
> +
>            allPython3Dependencies =
>              ps: lib.flatten (map (plugin: (plugin.python3Dependencies or (_: [ ])) ps) allPlugins);
>            python3Env = python3.withPackages allPython3Dependencies;
>  
> -          packdirStart = vimFarm "pack/${packageName}/start" "packdir-start" allPlugins;
> +          partitionGrammars = lib.partition (
> +            p: (p.passthru.isTreesitterGrammar or false) || (p.passthru.isTreesitterQuery or false)

suggestion: remove the unnecessary passthru and parentheses

```suggestion
            p: p.isTreesitterGrammar or false || p.isTreesitterQuery or false
```
