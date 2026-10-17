From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 23:34:00 +0000
Message-ID: <575183.rc4304981341@nixpkgs.nixlore.dev>
In-Reply-To: <575183.rc4303356676@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev> <575183.rc4303356676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#discussion_r4304981341
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -57,7 +62,14 @@ let
>    # It's necessary to consistently use backendStdenv when building with CUDA support,
>    # otherwise we get libstdc++ errors downstream.
>    # cuda imposes an upper bound on the gcc version
> -  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
> +  effectiveStdenv =
> +    if cudaSupport then

Yes, for example a NixOS machine with an NVIDIA GPU and an Intel GPU that sets `nixpkgs.config.cudaSupport = true`. syclSupport now makes cudaSupport default to false, so llama-cpp-sycl keeps the oneAPI stdenv. Setting both explicitly is marked broken, since ggml-sycl's CMake requires a SYCL C++ compiler.
