From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks_bootstrap: properly configure luarocks to set LUA_LIBDIR
Date: Mon, 11 May 2026 10:03:40 +0000
Message-ID: <518885.rc3217933287@nixpkgs.nixlore.dev>
In-Reply-To: <518885.patch.b78dd5d21792@nixpkgs.nixlore.dev>
References: <518885@nixpkgs.nixlore.dev> <518885.patch.b78dd5d21792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518885#discussion_r3217933287
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
>      if test -n "$lua_inc"; then
>          appendToVar configureFlags "--with-lua-include=$lua_inc"
>      fi
> +    lua_lib="${lua}/lib"
> +    if test -d "$lua_inc"; then

shouldnt this be `test -d "$lua_lib"` ?
