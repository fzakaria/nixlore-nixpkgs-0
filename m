From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Mon, 06 Oct 2025 07:30:58 +0000
Message-ID: <448444.rc2405182387@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403881606@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403881606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2405182387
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

> I would think its nearly a guarantee that more people have tried to have it run the tests on their compiled module and failed, compared to the number of people who have done it successfully.

Yes, I have done so myself.
My workaround was to add a `preCheck` and set up the `package.cpath` in a `.busted` file. See [toml-edit.lua](https://github.com/lumen-oss/toml-edit.lua/blob/350c5ff75d5e13629accba1024eac620e33e5e27/nix/overlay.nix#L26).

Note that in the readme, it tells non-nix users to run
```bash
mkdir luarocks
luarocks make --tree=luarocks
luarocks test
```
which is why I've opened

- https://github.com/luarocks/luarocks/issues/1836

> This way it does the build in the `buildPhase`, which makes intuitive sense to me at least.

From [the nixos reference manual](https://nixos.org/manual/nixpkgs/stable/):

> The build phase is responsible for actually building the package (e.g. compiling it).

> The install phase is responsible for installing the package in the Nix store under `$out`.

`luarocks make` builds and installs the package in a single command, so it's unclear which phase it should go in.
If we really wanted to get it right, we would have to run `luarocks make --tree <some_temp_build_directory>` and then copy `<some_temp_build_directory>` to `$out` in the `installPhase`.
This would also require additional configuration for the `checkPhase`.

But again, we should wait for @teto's feedback on this. Maybe he has some information about this that we haven't considered.
