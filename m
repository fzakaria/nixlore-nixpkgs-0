From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sun, 20 Sep 2026 03:23:41 +0000
Message-ID: <545516.rc4055936634@nixpkgs.nixlore.dev>
In-Reply-To: <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r4055936634
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -552,6 +560,9 @@ rec {
>  
>          nvimRequireCheckLuaPath = lib.optionalString (modules != [ ]) (lua.pkgs.getLuaPath luaEnv);
>          nvimRequireCheckLuaCPath = lib.optionalString (modules != [ ]) (lua.pkgs.getLuaCPath luaEnv);
> +        nvimRequireCheckPackPath = neovimUtils.packDir {
> +          plugins = vimPackageInfo.vimPackage;
> +        };

issue: keep check-only dependencies out of builds with `doCheck = false`

The new pack path and transitive Lua paths still reference `checkInputs` when checks are disabled, so a broken check-only plugin can now prevent evaluation. Guard all three attributes with `finalAttrs.doCheck` to preserve the disabled-check behavior.

```suggestion
        nvimRequireCheckLuaPath = lib.optionalString (finalAttrs.doCheck && modules != [ ]) (lua.pkgs.getLuaPath luaEnv);
        nvimRequireCheckLuaCPath = lib.optionalString (finalAttrs.doCheck && modules != [ ]) (lua.pkgs.getLuaCPath luaEnv);
        nvimRequireCheckPackPath = lib.optionalString finalAttrs.doCheck (neovimUtils.packDir {
          plugins = vimPackageInfo.vimPackage;
        });
```
