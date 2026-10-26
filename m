From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvs: support CUDA
Date: Mon, 26 Oct 2026 15:16:15 +0000
Message-ID: <577422.rc4378962728@nixpkgs.nixlore.dev>
In-Reply-To: <577422.rc4377503495@nixpkgs.nixlore.dev>
References: <577422@nixpkgs.nixlore.dev> <577422.rc4377503495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577422#discussion_r4378962728
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmvs/package.nix b/pkgs/by-name/op/openmvs/package.nix
> @@ -41,14 +46,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ''
> +  # pyOpenMVS hardcodes CUDA architectures (including ones CUDA 13 no longer supports) instead of
> +  # using CMAKE_CUDA_ARCHITECTURES. Removed upstream in
> +  # https://github.com/cdcseacave/openMVS/commit/b2f21a032376 (after v2.4.0).
> +  + lib.optionalString cudaSupport ''
> +    substituteInPlace libs/MVS/CMakeLists.txt \
> +      --replace-fail \
> +        'SET_TARGET_PROPERTIES(pyOpenMVS PROPERTIES CUDA_ARCHITECTURES "50;72;75")' \

We do, for the CMake argument CMAKE_CUDA_ARCHITECTURES.

We should never set or override CUDA_ARCHITECTURES. I believe that’s a failure to use CMake’s  mechanisms for discovery and parametrizing.
