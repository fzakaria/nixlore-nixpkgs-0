From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sat, 25 Jul 2026 14:10:18 +0000
Message-ID: <545516.rc3650298482@nixpkgs.nixlore.dev>
In-Reply-To: <545516.rc3650148154@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.rc3650148154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3650298482
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -525,6 +525,7 @@ rec {
>          getRequiredLuaModules = attrs: attrs.requiredLuaModules or attrs.passthru.requiredLuaModules or [ ];
>          modules = getRequiredLuaModules finalAttrs;
>          luaEnv = lua.withPackages (_: modules);
> +        checkPlugins = lib.filter (p: p.vimPlugin or false) (finalAttrs.checkInputs or [ ]);

Yes, it should not break without the filter.

Regarding Neovim plugins that depend on non plugin Lua packages:
1. I think external Lua packages are usually not loadable via runtimepath, they have to go in `requiredLuaModules` instead, which configures `package.path` and `package.cpath`:
```bash
    local -a luaPathArgs=()
    if [ -n "${nvimRequireCheckLuaPath:-}" ] || [ -n "${nvimRequireCheckLuaCPath:-}" ]; then
        luaPathArgs=(--cmd "lua package.path='${nvimRequireCheckLuaPath:-}'..';'..package.path; package.cpath='${nvimRequireCheckLuaCPath:-}'..';'..package.cpath")
    fi
```
2. Everything in `checkInputs` is merged into `buildInputs`, so they are already directly added to Neovim rtp by `neovim-require-check-hook.sh`:
```bash
    local checkInputs="${buildInputs[*]}"

...

                --cmd "set rtp+=${checkInputs// /,}" \
```

I put the filter there since the recursive traversal is intended only for the Vim plugins `dependencies` attribute. Removing it should still build correctly, but it will recursively traverse unrelated `dependencies` attribute from non plugins, and add (harmless) duplicate entries to runtimepath.
