From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: do not patch crt/math_functions.h on cuda 13
Date: Mon, 09 Feb 2026 17:13:25 +0000
Message-ID: <488738.rc2783653861@nixpkgs.nixlore.dev>
In-Reply-To: <488738.patch.71c7f2d50592@nixpkgs.nixlore.dev>
References: <488738@nixpkgs.nixlore.dev> <488738.patch.71c7f2d50592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488738#discussion_r2783653861
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
> @@ -168,7 +168,7 @@ buildRedist (finalAttrs: {
>        # The cospi|sinpi|rsqrt function signatures in include/common/math_functions.h do not match
>        # glibc 2.42's.
>        # Indeed, there they are declared with noexcept(true) which is not the case in cuda_nvcc.
> -      + lib.optionalString (lib.versionAtLeast glibc.version "2.42") ''
> +      + lib.optionalString ((cudaOlder "13.0") && (lib.versionAtLeast glibc.version "2.42")) ''

```suggestion
      + lib.optionalString (cudaOlder "13.0" && lib.versionAtLeast glibc.version "2.42") ''
```
