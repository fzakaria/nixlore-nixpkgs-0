From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Tue, 11 Aug 2026 11:24:25 +0000
Message-ID: <545516.rc3757494070@nixpkgs.nixlore.dev>
In-Reply-To: <545516.rc3744257625@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.rc3744257625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3757494070
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -523,7 +524,13 @@ rec {
> [...]
>          getRequiredLuaModules = attrs: attrs.requiredLuaModules or attrs.passthru.requiredLuaModules or [ ];
> -        modules = getRequiredLuaModules finalAttrs;
> +        checkDependencies = lib.unique (
> +          findDependenciesRecursively ((finalAttrs.dependencies or [ ]) ++ (finalAttrs.checkInputs or [ ]))
> +        );
> +        vimPackageInfo = neovimUtils.makeVimPackageInfo (
> +          lib.filter (p: p.passthru.vimPlugin or false) checkDependencies
> +        );

Thanks for catching this, I will add that filter to `checkInputs`.

Also: Should the `vimPlugin` `dependencies` attribute contain only Vim plugins?

I found only three exceptions that declare non Vim plugins in `dependencies`: `cmp-tmux`, `cmp-zsh` and `kenjutu-nvim`. I suppose they should go into `runtimeDeps` instead?

If `dependencies` contains only Vim plugins, doing the second filter before `makeVimPackageInfo` shouldn't be needed?
