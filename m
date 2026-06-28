From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: respect cudaCapabilities
Date: Sun, 28 Jun 2026 00:01:57 +0000
Message-ID: <535873.rc3487032059@nixpkgs.nixlore.dev>
In-Reply-To: <535873.patch.6944c7c7f7c8@nixpkgs.nixlore.dev>
References: <535873@nixpkgs.nixlore.dev> <535873.patch.6944c7c7f7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535873#discussion_r3487032059
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -203,6 +204,7 @@ stdenv'.mkDerivation (finalAttrs: {
>    ++ lib.optionals cudaSupport [
>      (lib.cmakeFeature "OPTIX_ROOT_DIR" "${optix}")
>      (lib.cmakeBool "WITH_CYCLES_CUDA_BINARIES" true)
> +    (lib.cmakeFeature "CYCLES_CUDA_BINARIES_ARCH" (lib.concatStringsSep ";" cudaArches))

Consider using `_cuda.lib.cmakeCudaArchitecturesString` instead since it's already formatted and correctly includes virtual architectures ( https://github.com/NixOS/nixpkgs/blob/5ed5db5124fddc76fd46f73344afdc7231c5081f/pkgs/development/cuda-modules/_cuda/lib/strings.nix#L196).
