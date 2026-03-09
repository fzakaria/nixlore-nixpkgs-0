From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Mon, 09 Mar 2026 16:38:08 +0000
Message-ID: <481511.rc2906602619@nixpkgs.nixlore.dev>
In-Reply-To: <481511.rc2886346457@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev> <481511.rc2886346457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511#discussion_r2906602619
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -156,7 +158,7 @@ let
>                # closure, as it doesn't have a rock tree :)
>                # luaLib.hasLuaModule
>                requiredLuaRocks = lib.filter luaLib.hasLuaModule (
> -                lua.pkgs.requiredLuaModules (self.finalPackage.nativeBuildInputs ++ self.propagatedBuildInputs)
> +                lua.pkgs.requiredLuaModules ([ luarocks_bootstrap ] ++ self.propagatedBuildInputs)

OK so apparently the `luarocksConfig` derivation is not referenced in the output at all, so there is no need to remove the nativeBuildInputs from there. I removed these diff hunks and everything works well :).
