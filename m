From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 14:59:12 +0000
Message-ID: <591060.rc4811554089@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811554089
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
> @@ -0,0 +1,292 @@
> [...]
> +      cp -r --no-preserve=mode ${src}/libraries/haskell98 haskell98
> +      ${mkTopdir "\"$PWD/haskell98\""}
> +      cd haskell98
> +      for module in Ix Array Bits CError CForeign CPUTime CString CTypes Char Complex \
> +                    Directory ForeignPtr IO Int List Locale MarshalAlloc MarshalArray \
> +                    MarshalError MarshalUtils Maybe Monad Ptr Random Ratio StablePtr \
> +                    Storable System Time Word; do
> +        (ulimit -v 8000000; timeout 1800 ${stage1Ghc} +RTS -K20M -RTS "-B$NIX_BUILD_TOP/topdir" \

Why are we setting the ulimit again here when we already uncapped it earlier?
