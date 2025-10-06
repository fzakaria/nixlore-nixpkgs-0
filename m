From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Mon, 06 Oct 2025 05:59:44 +0000
Message-ID: <448444.rc2405000963@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2404997660@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2404997660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2405000963
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -193,40 +197,25 @@ let
> [...]
>            nix_debug "ROCKSPEC $rockspecFilename"
>            luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$out ''${rockspecFilename}
>  
> -          runHook postInstall
> +          runHook postBuild
>          '';
>  
> +        postFixup =

https://github.com/NixOS/nixpkgs/blob/c7bd5ee54ce0a0eca2f8fac9b6e976fbb1021be8/pkgs/development/interpreters/lua-5/build-luarocks-package.nix#L204-L208

For the record, this is not new code, not sure why it is displaying like this now that I removed the rest of the installPhase
