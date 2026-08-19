From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm-metal: init at 0.3.0-unstable-2026-08-24
Date: Wed, 19 Aug 2026 14:41:02 +0000
Message-ID: <553128.rc3813988643@nixpkgs.nixlore.dev>
In-Reply-To: <553128.patch.88cf169722b5@nixpkgs.nixlore.dev>
References: <553128@nixpkgs.nixlore.dev> <553128.patch.88cf169722b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553128#discussion_r3813988643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -58,6 +68,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    substituteInPlace cmake/extension.cmake \
> +      --replace-fail "xcrun -sdk macosx metal" "${withMetalToolchainPath}/usr/bin/metal"
> +    substituteInPlace mlx/backend/metal/kernels/CMakeLists.txt \
> +      --replace-fail "xcrun -sdk macosx metal" "${withMetalToolchainPath}/usr/bin/metal"
> +    substituteInPlace mlx/distributed/jaccl/lib/CMakeLists.txt \
> +      --replace-fail "xcrun --sdk macosx --show-sdk-version" "echo ${stdenv.hostPlatform.darwinSdkVersion}"
> +    substituteInPlace mlx/backend/metal/make_compiled_preamble.sh \
> +      --replace-fail "xcrun -sdk macosx metal" "${withMetalToolchainPath}/usr/bin/metal"

```suggestion
    substituteInPlace cmake/extension.cmake mlx/backend/metal/make_compiled_preamble.sh mlx/backend/metal/kernels/CMakeLists.txt  \
      --replace-fail "xcrun -sdk macosx metal" "${withMetalToolchainPath}/usr/bin/metal"
    substituteInPlace mlx/distributed/jaccl/lib/CMakeLists.txt \
      --replace-fail "xcrun --sdk macosx --show-sdk-version" "echo ${stdenv.hostPlatform.darwinSdkVersion}"
```
