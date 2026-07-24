From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Fri, 24 Jul 2026 02:19:19 +0000
Message-ID: <513735.rc3642542148@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.36707e871e04@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.36707e871e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3642542148
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -222,14 +235,20 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>        pname = "triton-pytest";
>        inherit (triton) version src;
>  
> -      requiredSystemFeatures = [ "cuda" ];
> +      requiredSystemFeatures = [ ] ++ lib.optionals cudaSupport [ "cuda" ];

`passthru.gpuCheck` runs Triton's full unit test suite (python/test/unit) and is a CUDA-only check. Making `requiredSystemFeatures` conditional allows this derivation to be scheduled/built on non-CUDA builders (e.g. Darwin), where it will fail at runtime. Keep the hard CUDA requirement here, and use `cudaSupport` only to conditionally add CUDA-specific Python deps.
