From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.28.0 -> 0.29.0
Date: Wed, 07 Oct 2026 22:16:50 +0000
Message-ID: <571401.rc4212571571@nixpkgs.nixlore.dev>
In-Reply-To: <571401.rc4211611739@nixpkgs.nixlore.dev>
References: <571401@nixpkgs.nixlore.dev> <571401.rc4211611739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571401#discussion_r4212571571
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

I'm sorry but no, we shouldn't add this I think.
`vllm` is moving extremely fast. So, naturally, as soon as we're not packaging the latest version (like here), there will always be plenty of features that will not yet be in our version.
The goal here is to package `0.29.0` and not to backport all features from future releases depending on our needs.

Of course, if it's a major regression and/or if it affects the proper functioning of the package, then we should grab it.
However, when an issue this bad happens upstream, they usually release a patch version (0.29.1).
