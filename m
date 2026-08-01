From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sat, 01 Aug 2026 20:17:15 +0000
Message-ID: <545516.rc3696543320@nixpkgs.nixlore.dev>
In-Reply-To: <545516.rc3696534013@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.rc3696534013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3696543320
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -523,7 +524,11 @@ rec {
> [...]
>        let
>          getRequiredLuaModules = attrs: attrs.requiredLuaModules or attrs.passthru.requiredLuaModules or [ ];
> -        modules = getRequiredLuaModules finalAttrs;
> +        checkDependencies = lib.unique (
> +          findDependenciesRecursively ((finalAttrs.dependencies or [ ]) ++ (finalAttrs.checkInputs or [ ]))
> +        );
> +        vimPackageInfo = neovimUtils.makeVimPackageInfo checkDependencies;
> +        modules = lib.unique (getRequiredLuaModules finalAttrs ++ vimPackageInfo.luaDependencies);

leveraging the packpath should allow to get rid of the

```
                --cmd "set rtp+=${deps// /,}" \
                --cmd "set rtp+=${nativeCheckInputs// /,}" \
                --cmd "set rtp+=${checkInputs// /,}" \
```
