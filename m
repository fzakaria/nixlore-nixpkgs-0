From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages.{bcrypt,enet,etlua,luacov-reporter-lcov,nginx-lua-prometheus}: init
Date: Fri, 20 Mar 2026 00:03:47 +0000
Message-ID: <501454.rc2963361621@nixpkgs.nixlore.dev>
In-Reply-To: <501454.patch.9ca3b88770f8@nixpkgs.nixlore.dev>
References: <501454@nixpkgs.nixlore.dev> <501454.patch.9ca3b88770f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501454#discussion_r2963361621
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -147,6 +148,18 @@ in
> [...]
> +    postPatch = ''
> +      sed -i '/#include "lauxlib.h"/a\
> +      #if LUA_VERSION_NUM >= 502\
> +        #define luaL_checkint(L,n) ((int)luaL_checkinteger(L, (n)))\
> +        #define luaL_register(L,n,f) ((n) ? luaL_newlib(L,f) : luaL_setfuncs(L,f,0))\
> +      #endif
> +      ' enet.c
> +    '';

Could benefit from an explanatory comment.
