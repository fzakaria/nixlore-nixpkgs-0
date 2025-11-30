From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 30 Nov 2025 18:12:42 +0000
Message-ID: <445672.rc2574419000@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2573614703@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2573614703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2574419000
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -340,7 +340,14 @@ let
> [...]
> -    ];
> +    ]
> +    # Inform GHC that we can't load dynamic libraries which forces iserv-proxy to load static libraries
> +    ++
> +      lib.optionals
> +        (targetPlatform.isAndroid || (targetPlatform.isMusl && hostPlatform != targetPlatform))
> +        [
> +          "*.ghc.cabal.configure.opts += --flags=-dynamic-system-linker"

I tried the other cases in `enableShared`, i.e. windows, iOSPrebuilt, ghcjs - but I can't even get to a sensible error message for the first two and ghcjs works regardless. So I guess we can keep it at `isStatic` here for now.
