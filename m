From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Mon, 02 Mar 2026 00:05:41 +0000
Message-ID: <487987.rc2870030144@nixpkgs.nixlore.dev>
In-Reply-To: <487987.patch.fb6aa28a5360@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev> <487987.patch.fb6aa28a5360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#discussion_r2870030144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -485,6 +519,14 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
>      flashinfer
>      nvidia-ml-py
> +  ]
> +  ++ lib.optionals rocmSupport [
> +    rocmPackages.rocminfo
> +    amdsmi
> +    datasets
> +    flash-attn

No point including flash-attn, while it is marked broken if `!cudaSupport`.
