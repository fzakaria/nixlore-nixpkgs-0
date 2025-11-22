From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sat, 22 Nov 2025 00:36:15 +0000
Message-ID: <439258.rc2551440108@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2550240327@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2550240327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2551440108
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,268 @@
> [...]
> +            -e '/^[a-z-]*include-dirs/a \    ${lib.getDev libPackage}/include' \
> +            -e '/^[a-z-]*library-dirs/a \    ${lib.strings.makeLibraryPath [ libPackage ]}'
> +        done
> +      done
> +    '') extraLibraryMapping)
> +
> +    +
> +      # Rename needed libraries and binaries, fix interpreter

Not possible, since `autoPatchelf` makes everything segfault as commented further down.

There is also no way to tell the `autoPatchelfHook` to do *just* interpreter patching:
https://github.com/NixOS/nixpkgs/blob/64a5bece096e4d76a87b1b4c41e055253b95839b/pkgs/build-support/setup-hooks/auto-patchelf.sh
