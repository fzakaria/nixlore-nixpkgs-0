From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 21 Nov 2025 16:00:21 +0000
Message-ID: <439258.rc2550240327@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2550240327
X-GitHub-Login: sternenseemann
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

If possible, it's probably simpler to use `autoPatchelfHook` instead.
