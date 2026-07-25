From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sat, 25 Jul 2026 12:15:14 +0000
Message-ID: <545516.rc3650148154@nixpkgs.nixlore.dev>
In-Reply-To: <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3650148154
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -525,6 +525,7 @@ rec {
>          getRequiredLuaModules = attrs: attrs.requiredLuaModules or attrs.passthru.requiredLuaModules or [ ];
>          modules = getRequiredLuaModules finalAttrs;
>          luaEnv = lua.withPackages (_: modules);
> +        checkPlugins = lib.filter (p: p.vimPlugin or false) (finalAttrs.checkInputs or [ ]);

question: does it break without the filter? Asking because Neovim plugins can also depend on Lua packages that aren't plugins.
