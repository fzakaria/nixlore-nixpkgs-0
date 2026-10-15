From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 01:02:31 +0000
Message-ID: <573885.rc4277913474@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.5b5e802415ce@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.5b5e802415ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4277913474
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -106,8 +112,10 @@ stdenv'.mkDerivation (finalAttrs: {
>      rocmPackages.hipblaslt
>      rocmPackages.rocblas
>      rocmPackages.rocsolver
> -    rocmPackages.rocsolver
>      rocmPackages.miopen
> +    # rocm_smi-config.cmake (pulled via find_package(Torch)->Caffe2 LoadHIP) runs
> +    # pkg_check_modules(libdrm) in ROCm 10, so libdrm.pc must be on PKG_CONFIG_PATH.

slop comment that isn't needed
