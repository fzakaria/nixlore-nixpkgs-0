From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Mon, 03 Nov 2025 22:35:40 +0000
Message-ID: <457803.rc2488054972@nixpkgs.nixlore.dev>
In-Reply-To: <457803.rc2487921608@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev> <457803.rc2487921608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#discussion_r2488054972
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
> @@ -114,10 +116,17 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  postFixup = ''
> -    _overrideFirst outputStatic "static" "lib" "out"
> -    moveToOutput lib/libnccl_static.a "''${!outputStatic:?}"
> -  '';
> +  postFixup =
> +    # Since CUDA 12.8, the cuda_nvcc path leaks in the libnccl.so's `.nv_fatbin` section:
> +    # &devrt -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-...nvcc-.../bin/...

(make them all `e`, like `/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-`)
