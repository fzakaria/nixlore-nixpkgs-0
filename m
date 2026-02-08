From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: patch math_functions.h signatures
Date: Sun, 08 Feb 2026 22:55:37 +0000
Message-ID: <484031.rc2780005495@nixpkgs.nixlore.dev>
In-Reply-To: <484031.rc2779671645@nixpkgs.nixlore.dev>
References: <484031@nixpkgs.nixlore.dev> <484031.rc2779671645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484031#discussion_r2780005495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
> @@ -163,6 +164,32 @@ buildRedist (finalAttrs: {
>            "''${!outputBin:?}/bin/nvcc" \
>            --prefix PATH : ${lib.makeBinPath [ backendStdenv.cc ]}
>        ''
> +      # Fix compatibility with glibc 2.42:
> +      # The cospi|sinpi|rsqrt function signatures in include/common/math_functions.h do not match
> +      # glibc 2.42's.
> +      # Indeed, there they are declared with noexcept(true) which is not the case in cuda_nvcc.
> +      + lib.optionals (lib.versionAtLeast glibc.version "2.42") ''

Sorry...
Opened https://github.com/NixOS/nixpkgs/pull/488516.
