From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovim: symlink treesitter grammars in the wrapper
Date: Sun, 18 Jan 2026 15:40:13 +0000
Message-ID: <479049.rc2702513213@nixpkgs.nixlore.dev>
In-Reply-To: <479049.rc2702424234@nixpkgs.nixlore.dev>
References: <479049@nixpkgs.nixlore.dev> <479049.rc2702424234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479049#discussion_r2702513213
X-GitHub-Login: PerchunPak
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

I think it is a nice feature to differentiate grammars from queries, without grepping `drv.name`
