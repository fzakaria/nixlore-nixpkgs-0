From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Tue, 07 Oct 2025 20:04:11 +0000
Message-ID: <448444.rc2411763871@nixpkgs.nixlore.dev>
In-Reply-To: <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2411763871
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -193,10 +197,16 @@ let
> [...]
> +          # If no argument is given, it looks for a rockspec in the current directory
> +          # but some packages have several rockspecs in their source directory so
> +          # we force the use of the upper level since it is
> +          # the sole rockspec in that folder
> +          # maybe we could reestablish dependency checking via passing --rock-trees
> +          nix_debug "ROCKSPEC $rockspecFilename"
> +          export LUAROCKS_TREE_PATH=$(mktemp -d)
> +          luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$LUAROCKS_TREE_PATH ''${rockspecFilename}

```suggestion
          luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree="$LUAROCKS_TREE_PATH" ''${rockspecFilename}
          eval "$(luarocks path --tree="$LUAROCKS_TREE_PATH" --full)"
```

Now that I have it split up between build and install phase, this is necessary, but only if you override the lib_modules_path luarocks config option, which will cause it to look in the wrong place... Meaning the drv doesnt know where to look for the luarocks path for the tests automatically... meaning that this is a thing we should do if we split the build and install phases...
