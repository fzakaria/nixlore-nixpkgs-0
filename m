From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Sat, 04 Oct 2025 10:02:05 +0000
Message-ID: <448444.rc2403887556@nixpkgs.nixlore.dev>
In-Reply-To: <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2403887556
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -198,6 +198,16 @@ let
>                LUAROCKS_EXTRA_ARGS=" --verbose"

1 thing I do want to know is if we should be setting LUAROCKS_EXTRA_ARGS in configurePhase instead to allow people to set it in preBuild?

A search for LUAROCKS_EXTRA_ARGS in nixpkgs shows ONLY the definition for buildLuarocksPackage so I don't think anyone is even using that. But we could move that back to configurePhase if we wanted, it would be a good move. I will test that out and add that if it all checks out.
