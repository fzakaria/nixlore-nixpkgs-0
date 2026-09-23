From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: replace `cudatoolkit` with `cuda_nvcc`
Date: Wed, 23 Sep 2026 11:22:56 +0000
Message-ID: <566079.rc4081865628@nixpkgs.nixlore.dev>
In-Reply-To: <566079.patch.6034096321e8@nixpkgs.nixlore.dev>
References: <566079@nixpkgs.nixlore.dev> <566079.patch.6034096321e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566079#discussion_r4081865628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "ENABLE_APPSTYLES" true)
>    ]
>    ++ lib.optionals enableCuda [
> -    "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}"
> +    "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cuda_nvcc}"

```suggestion
    (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" cudaPackages.cuda_nvcc.outPath)
```
if you don't mind.
