From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Mon, 06 Oct 2025 08:13:31 +0000
Message-ID: <448444.rc2405284163@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403875949@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403875949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2405284163
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -209,21 +219,6 @@ let
>  
>          installPhase = ''

Mostly yes I have been. Most of the compiled modules in nixpkgs use other means of building themselves (probably partly because of this issue) so there arent a ton to test but, it seemed to cause issues with some packages, including tomlua which I was hoping to submit, but that isnt the only one.

It seemed a reasonable test case.

There are a lot of lua packages that may have makefiles though, and this would cause most of those to fail. And if they don't have a makefile, calling make install would also fail

When using buildLuarocksPackage, one would expect the build to be ran via luarocks, not via make

So, that would be why I have it disabled as it is now.
