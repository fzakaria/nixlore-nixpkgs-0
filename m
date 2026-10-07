From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.28.0 -> 0.29.0
Date: Wed, 07 Oct 2026 20:25:47 +0000
Message-ID: <571401.rc4211611739@nixpkgs.nixlore.dev>
In-Reply-To: <571401.patch.5fab04a6fb70@nixpkgs.nixlore.dev>
References: <571401@nixpkgs.nixlore.dev> <571401.patch.5fab04a6fb70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571401#discussion_r4211611739
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -405,14 +405,17 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
>    patches = [
>      ./0002-setup.py-nix-support-respect-cmakeFlags.patch
>      ./0003-propagate-pythonpath.patch
>      ./0005-drop-intel-reqs.patch
>      ./0006-drop-rocm-extra-reqs.patch
> +    # Fix MoE models on RDNA3 (gfx1100)
> +    # https://github.com/vllm-project/vllm/pull/55522
> +    ./0007-fix-rdna3-wna16-moe-intermediate-size.patch

Can't we just `fetchpatch` it?
