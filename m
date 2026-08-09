From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sun, 09 Aug 2026 15:18:09 +0000
Message-ID: <545516.rc3744257625@nixpkgs.nixlore.dev>
In-Reply-To: <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3744257625
X-GitHub-Login: khaneliman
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

issue (blocking): filter non-plugin check inputs before recursion

`checkInputs` accepts ordinary check tools, so traversing their unrelated `dependencies` metadata can now fail evaluation before the later Vim-plugin filter. I reproduced this with a non-plugin check input whose `passthru.dependencies` must remain opaque: this head fails, while previously approved `bd72767` succeeds.

```suggestion
        checkPlugins = lib.filter (
          p: p.passthru.vimPlugin or false
        ) (finalAttrs.checkInputs or [ ]);
        checkDependencies = lib.unique (
          findDependenciesRecursively ((finalAttrs.dependencies or [ ]) ++ checkPlugins)
        );
        vimPackageInfo = neovimUtils.makeVimPackageInfo (
          lib.filter (p: p.passthru.vimPlugin or false) checkDependencies
        );
```
