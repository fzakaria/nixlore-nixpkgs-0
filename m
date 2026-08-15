From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sat, 15 Aug 2026 00:12:10 +0000
Message-ID: <545516.rc3787909751@nixpkgs.nixlore.dev>
In-Reply-To: <545516.rc3744257625@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.rc3744257625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3787909751
X-GitHub-Login: teto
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

> Should the vimPlugin dependencies attribute contain only Vim plugins?

I believe so. 

> I suppose they should go into runtimeDeps instead?

I believe so as well.

> If dependencies contains only Vim plugins, doing the second filter before makeVimPackageInfo shouldn't be needed?

Maybe. This gets exposed as a public API kinda and might deal with plugins defined outside nixpkgs so being defensive avoids putting zsh in the vim package. One can argue it hides the fault while making nixpkgs slower. So maybe we can remove this but I suggest if we do, let's do it in another PR so we can merge this.
