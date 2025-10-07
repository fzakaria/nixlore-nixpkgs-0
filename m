From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Tue, 07 Oct 2025 17:39:51 +0000
Message-ID: <448444.rc2411418248@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403881606@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403881606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2411418248
X-GitHub-Login: mrcjkb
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

> installing files in a tempdir to just move them in $out in installPhase felt sad.

The more I think about it, the less "sad" I think it is.
The implementation details don't really have to matter. Doing this gives users a clean API with _behaviour_ that occurs when expected.

> I do not know, I think we might have to then add --tree=$ourtempdir to the checkPhase and also the check hook

How does luarocks find the built package in the `checkPhase`? I'd assume it's because it's on the `package.path` and `package.cpath`?
LuaRocks doesn't specify that the package needs to be installed before running `luarocks test`. So if want to go down this route, we can just setup the Lua paths to include the temp directory during the `checkPhase`.
