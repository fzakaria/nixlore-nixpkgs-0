From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: 1.21.0 -> 1.22.0
Date: Thu, 10 Sep 2026 16:39:34 +0000
Message-ID: <531985.rc3981377495@nixpkgs.nixlore.dev>
In-Reply-To: <531985.patch.3318f06243a6@nixpkgs.nixlore.dev>
References: <531985@nixpkgs.nixlore.dev> <531985.patch.3318f06243a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531985#discussion_r3981377495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
> @@ -92,10 +99,14 @@ stdenv.mkDerivation (finalAttrs: {
>    preBuild = ''
>      pushd ..
>      nixLog "exporting cmakeFlags as CMAKE_ARGS for Python build"
> -    export CMAKE_ARGS="''${cmakeFlags[*]}"
> +    # Reuse the C++ build flags, additionally enabling the Python extension for the wheel.
> +    export CMAKE_ARGS="''${cmakeFlags[*]} -DONNX_BUILD_PYTHON=ON"
>      nixLog "building Python wheel"
> +    # --skip-dependency-check: upstream pins protobuf==4.25.1 as a build dep, but we build against

Can we patch out the version pin instead?
