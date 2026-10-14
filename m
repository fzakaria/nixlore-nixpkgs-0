From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 16:21:38 +0000
Message-ID: <573885.rc4273403142@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.5680940d9e48@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.5680940d9e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4273403142
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -399,6 +400,22 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
> [...]
>        --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" ""
>    ''
> +  # With real CK (mfma targets), USE_ROCM_CK_SDPA turns on and torch's CK-Tile
> +  # FMHA codegen runs `bash -c "<dir>/add_make_kernel_pt.sh ..."` at configure
> +  # time; that .sh has a `#!/bin/bash` shebang which doesn't exist in the Nix
> +  # sandbox (bad interpreter). Patch its shebang so the codegen step succeeds.
> +  + lib.optionalString rocmSupport ''
> +    patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck

pointlessly duplicates line 395
