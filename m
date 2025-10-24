From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 21:22:10 +0000
Message-ID: <445672.rc2462009680@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454429715@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454429715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2462009680
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -342,7 +342,14 @@ let
> [...]
> +    ]
> +    ++
> +      # This forces iserv-proxy to load static libraries
> +      lib.optionals
> +        (targetPlatform.isAndroid || (targetPlatform.isMusl && hostPlatform != targetPlatform))
> +        [
> +          "*.ghc.cabal.configure.opts += --flags=-dynamic-system-linker"
> +        ];

Comment before `++` is a bit more consistent with the style elsewhere, I think.
