From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openvino: add npu support
Date: Mon, 17 Aug 2026 01:06:25 +0000
Message-ID: <553041.rc3793283539@nixpkgs.nixlore.dev>
In-Reply-To: <553041.patch.ecb83dbc9492@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev> <553041.patch.ecb83dbc9492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041#discussion_r3793283539
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -170,6 +201,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      mkdir -p $python/lib
>      mv $lib/lib/python* $python/lib/
> +  ''
> +  + lib.optionalString npuSupport ''
> +    mkdir -p $lib/lib/openvino
> +    cp ${npuCompiler}/lib/libopenvino_intel_npu_compiler*.so $lib/lib/openvino/
> +    cp ${npuCompiler}/lib/libnpu_interpreter_runtime.so \
> +      $lib/lib/openvino/libopenvino_intel_npu_vm_runtime.so

This works, but an alternative is to replace the `npu.patch` with a patch that replaces the `lsb_release` calls with Ubuntu 24.04
