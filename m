From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Mon, 06 Oct 2025 08:30:15 +0000
Message-ID: <448444.rc2405327188@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403881606@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403881606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2405327188
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -198,6 +198,16 @@ let
> [...]
> +          # After the build is complete, it also installs the rock.
> +          # If no argument is given, it looks for a rockspec in the current directory
> +          # but some packages have several rockspecs in their source directory so
> +          # we force the use of the upper level since it is
> +          # the sole rockspec in that folder
> +          # maybe we could reestablish dependency checking via passing --rock-trees
> +          nix_debug "ROCKSPEC $rockspecFilename"
> +          luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$out ''${rockspecFilename}

building it in preCheck isn't the worst idea I have ever heard.

I'm not using busted, [this file is my testing library](https://github.com/BirdeeHub/tomlua/blob/master/tests/gambiarra.lua), but its launched via a lua script which I can add whatever I want to the cpath in, it has no dependencies other than lua and the library it is testing. Problem was the library it tests hadn't been built yet.

You would still be building it twice though if you built it in preCheck, and its overall not very satisfying, as it means people need to make modifications just to use the simplest default method of using luarocks with a compiled module, when it could "just work". I have tested it both with builtin luarocks method without a makefile and with the current makefile method.

I would be fine with building to a temp directory first, although I find it slightly unnecessary.

Im down for waiting for feedback, would not have made the PR if I was not :smile:
