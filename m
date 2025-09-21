From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 21 Sep 2025 07:11:39 +0000
Message-ID: <439258.rc2366009182@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359645365@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359645365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2366009182
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +        -e 's/"powerpc64-linux-gnu-g++")/"g++")/g' \
> +        -e 's/"powerpc64-linux-gnu-ld")/"ld")/g' \
> +        -e 's/"powerpc64-linux-gnu-ar")/"ar")/g' \
> +        -e 's/"powerpc64-linux-gnu-ranlib")/"ranlib")/g' \
> +        -e 's/"llc-18")/"llc")/g' \
> +        -e 's/"opt-18")/"opt")/g' \
> +        -e 's/"Use LibFFI", "YES"/"Use LibFFI", "NO"/g' \
> +        -e 's|"C compiler link flags", ""|"C compiler link flags", "-L${libffi.out}/lib -L${numactl.out}/lib"|g' \

> We make an effort to add this to the package db above

Where exactly does that happen in the derivation?
