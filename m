From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 21 Nov 2025 15:59:39 +0000
Message-ID: <439258.rc2550238340@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2550238340
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,268 @@
> [...]
> +    # Linking to non-compiler libraries requires GHC to know about our non-FHS paths for those libraries
> +    + (lib.strings.concatMapAttrsStringSep "\n" (libName: libPackage: ''
> +      for packageDbDir in $(find . -name package.conf.d); do
> +        for packageDb in $(grep -l 'extra-libraries:.*${libName}' "$packageDbDir"/*.conf); do
> +          echo "Patching include & library path for ${libName} into package DB: $packageDb"
> +          sed -i "$packageDb" \
> +            -e '/^[a-z-]*include-dirs/a \    ${lib.getDev libPackage}/include' \
> +            -e '/^[a-z-]*library-dirs/a \    ${lib.strings.makeLibraryPath [ libPackage ]}'

Hm, I wonder if it would be clearer to simply do `${lib.getLib libPackage}/lib` instead.
