From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] cudaPackages: various component updates
Date: Thu, 08 Oct 2026 21:50:12 +0000
Message-ID: <570160.rc4224492358@nixpkgs.nixlore.dev>
In-Reply-To: <570160.patch.b227c7566a6d@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev> <570160.patch.b227c7566a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160#discussion_r4224492358
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
> @@ -133,40 +139,52 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
>      (cmakeBool "BUILD_PLUGINS" false)
>      (cmakeBool "BUILD_SAMPLES" true)
>  
> -    # Build configuration
> -    (cmakeFeature "GPU_ARCHS" (replaceStrings [ ";" ] [ " " ] flags.cmakeCudaArchitecturesString))
> +  ]
> +  # CMakeLists.txt reads CMAKE_CUDA_ARCHITECTURES instead of GPU_ARCHS as of 11.3, and otherwise defaults to a fixed
> +  # list of architectures which may not be supported by the CUDA compiler.

HAHAHAHAHAHA.
ha.
