From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frei0r & gavl: fix build failures with cuda and darwin
Date: Thu, 06 Aug 2026 21:56:00 +0000
Message-ID: <549747.rc3732088133@nixpkgs.nixlore.dev>
In-Reply-To: <549747.patch.54f5c94aae10@nixpkgs.nixlore.dev>
References: <549747@nixpkgs.nixlore.dev> <549747.patch.54f5c94aae10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549747#discussion_r3732088133
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frei0r/package.nix b/pkgs/by-name/fr/frei0r/package.nix
> @@ -29,15 +29,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    cudaPackages.cuda_nvcc
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "WITHOUT_GAVL" (!stdenv.hostPlatform.isLinux))
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    (lib.cmakeFeature "CUDAToolkit_ROOT" "${lib.getBin cudaPackages.cuda_nvcc}")

I don't think you need to set `CUDAToolkit_ROOT` yourself, `setupCudaHook` should do it for you automatically (also see https://github.com/NixOS/nixpkgs/pull/545542)

not 100% sure if that's true and if it matters though
