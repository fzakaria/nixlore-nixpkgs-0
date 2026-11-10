From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages: use pkgConfigCheckHook
Date: Tue, 10 Nov 2026 03:45:15 +0000
Message-ID: <585270.rc4520886864@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270#discussion_r4520886864
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
> @@ -108,9 +113,6 @@ buildRedist (finalAttrs: {
>  
>    meta = {
>      description = "CUDA Runtime";
> -    pkgConfigModules = [
> -      "cuda"
> -      "cudart"
> -    ];
> +    inherit (finalAttrs) pkgConfigModules;

perhaps we just adopt the logic in `buildRedist` to read from `meta.pkgConfigModules` instead of doing this inherit dance everywhere?
