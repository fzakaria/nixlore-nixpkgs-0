From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Tue, 07 Oct 2025 18:07:31 +0000
Message-ID: <448444.rc2411485773@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403881606@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403881606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2411485773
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

> cp: target '/nix/store/v3s15drf7393zxm1pz23yfx53lp7i1qi-luajit2.1-luabitop-1.0.2-3': No such file or directory

You have to `mkdir -p $out` before copying to it. Or, use `man install` to do it in one command.
