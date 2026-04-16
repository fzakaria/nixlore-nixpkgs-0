From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: provide TensorRT support
Date: Thu, 16 Apr 2026 13:46:22 +0000
Message-ID: <509976.rc3093645169@nixpkgs.nixlore.dev>
In-Reply-To: <509976.rc3093640320@nixpkgs.nixlore.dev>
References: <509976@nixpkgs.nixlore.dev> <509976.rc3093640320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509976#discussion_r3093645169
X-GitHub-Login: SomeoneSerge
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

That said, I suspect we could just as well set this to "" or "/dev/null" and it would pick up the path based on the list constructed from `buildInputs`
