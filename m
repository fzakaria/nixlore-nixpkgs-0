From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Sat, 04 Oct 2025 09:42:44 +0000
Message-ID: <448444.rc2403881606@nixpkgs.nixlore.dev>
In-Reply-To: <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2403881606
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

note(needs-discussion): the underlying issue is a luarocks issue, not a nixpkgs issue. 

`luarocks test` should not depend on `luarocks make` or `luarocks build` having been run.
Other package managers don't have this problem.
`lx test` will build the package and set up the paths before running tests.
`cargo test` builds the crate it's testing in debug mode before running tests.

Semantically, `luarocks make` is both a "build" and an "install", so I'm not sure if it matters in which phase it is called.

But this is a *breaking change*. Even if no packages in nixpkgs break because of this, packages outside of nixpkgs that use `buildLuarocksPackage` could break. 
So if we decide to go with this change, this PR should probably add an entry to the release notes.

Personally, I'd prefer to see a fix in luarocks (that more people could benefit from), not a workaround in nixpkgs.

CC @teto what are your thoughts on this?
Did you have a reason for running `luarocks make` in the `installPhase` and not in the `buildPhase`?
