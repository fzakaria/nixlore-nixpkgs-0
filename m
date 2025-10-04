From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Sat, 04 Oct 2025 09:52:23 +0000
Message-ID: <448444.rc2403884678@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403881606@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403881606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2403884678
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

To get my side in on the argument about this I have a few points.

generally people are using buildLuarocksPackage FOR its build and install phases, so they tend not to want to touch them

I would think its nearly a guarantee that more people have tried to have it run the tests on their compiled module and failed, compared to the number of people who have done it successfully.

In order to get them to run successfully, you are required to either override and remove the entire buildInputs and checkPhase and add your own, OR add to postBuild what I just added to build instead of install, and then remove the installPhase (or dont remove the installPhase and accept that its just gonna run twice and thats fine which it is its just slower). If they did add it to postBuild, running it twice in that manner won't break their package either.

And for packages that are not compiled modules, it doesnt really matter either way. There is no build to do. (which is also why it has been "fine" for this long). I would be quite surprised if this change broke anyones package inside or outside of nixpkgs.

Also luarocks has been like this for a very very long time, and this has also been broken in nixpkgs in this way for a very long time. This function will always use luarocks, it feels better to have it work with luarocks as it is. And if they fix it in luarocks, this solution still will be correct. This way it does the build in the buildPhase, which makes intuitive sense to me at least.
