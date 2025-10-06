From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Mon, 06 Oct 2025 05:57:11 +0000
Message-ID: <448444.rc2404997660@nixpkgs.nixlore.dev>
In-Reply-To: <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2404997660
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

wait, why is this showing up in the diff now that I removed the install phase?
