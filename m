From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 04 Jun 2026 05:38:48 +0000
Message-ID: <498040.rc3353751813@nixpkgs.nixlore.dev>
In-Reply-To: <498040.r4425153291@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.r4425153291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3353751813
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -571,9 +593,23 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
> -
>    pythonImportsCheck = [ "vllm" ];
> +  makeWrapperArgs =
> +    lib.optionals cudaSupport [
> +      "--set"
> +      "VLLM_NCCL_SO_PATH"
> +      "${cudaPackages.nccl}/lib/libnccl.so"
> +    ]

Some CUDA platforms do not support `nccl`, so this should be conditional (see other logic around `nccl` in this file)
