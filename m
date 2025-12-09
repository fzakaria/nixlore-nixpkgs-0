From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Tue, 09 Dec 2025 08:50:32 +0000
Message-ID: <463879.rc2601659339@nixpkgs.nixlore.dev>
In-Reply-To: <463879@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#discussion_r2601659339
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1625,9 +1625,27 @@ builtins.intersectAttrs super {
> [...]
> +        lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
> +          preBuild = ''
> +            DYLD_INSERT_LIBRARIES="''${DYLD_INSERT_LIBRARIES:+$DYLD_INSERT_LIBRARIES:}$(pkg-config --variable=libdir nix-store)/libnixstore.dylib:$(pkg-config --variable=libdir nix-util)/libnixutil.dylib"
> +            export DYLD_INSERT_LIBRARIES
> +            echo "DYLD_INSERT_LIBRARIES=$DYLD_INSERT_LIBRARIES"
> +          ''
> +          + (old.preBuild or "");
> +        }

Since this is specific to darwin, this should probably go into `configuration-darwin.nix` instead!
