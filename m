From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Fri, 27 Mar 2026 07:57:58 +0000
Message-ID: <503891.rc2999532561@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#discussion_r2999532561
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -66,46 +68,47 @@ effectiveStdenv.mkDerivation rec {
> [...]
> -  ]
> -  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
> -    # Unless these are set, the build will attempt to use `Accelerate` on darwin, see:
> -    # https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v5.13.0/SuiteSparse_config/SuiteSparse_config.mk#L368
> -    "BLAS=-lblas"
> -    "LAPACK=-llapack"
> +    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" true)
>    ];

Or simply: (without the `lib.optionals`)
```suggestion
    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
```
