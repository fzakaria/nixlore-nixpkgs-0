From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: provide TensorRT support
Date: Mon, 21 Sep 2026 05:07:08 +0000
Message-ID: <509976.rc4059396258@nixpkgs.nixlore.dev>
In-Reply-To: <509976.rc3093640320@nixpkgs.nixlore.dev>
References: <509976@nixpkgs.nixlore.dev> <509976.rc3093640320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509976#discussion_r4059396258
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -275,6 +277,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
>      (lib.cmakeFeature "onnxruntime_NVCC_THREADS" "1")
>    ]
> +  ++ lib.optionals tensorrtSupport [
> +    (lib.cmakeBool "onnxruntime_USE_TENSORRT" true)
> +    (lib.cmakeBool "onnxruntime_USE_TENSORRT_BUILTIN_PARSER" true)
> +    (lib.cmakeFeature "onnxruntime_TENSORRT_HOME" "${cudaPackages.tensorrt}")

`onnxruntime_providers_tensorrt.cmake` also uses this value to as a hint to a couple of `find_library` calls.

As it's only ever used as a hint at all, I agree with the `""` approach (rather than attempt to deal with split outputs)
