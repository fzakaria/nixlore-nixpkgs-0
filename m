From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch*: move env variables into env for structuredAttrs
Date: Wed, 18 Feb 2026 22:36:04 +0000
Message-ID: <491399.rc2824785945@nixpkgs.nixlore.dev>
In-Reply-To: <491399.rc2824785201@nixpkgs.nixlore.dev>
References: <491399@nixpkgs.nixlore.dev> <491399.rc2824785201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491399#discussion_r2824785945
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -420,35 +420,76 @@ buildPythonPackage.override { inherit stdenv; } rec {
> [...]
> -
> -  # Explicitly enable MPS for Darwin
> -  USE_MPS = setBool stdenv.hostPlatform.isDarwin;
> -
> -  # building torch.distributed on Darwin is disabled by default
> -  # https://pytorch.org/docs/stable/distributed.html#torch.distributed.is_available
> -  USE_DISTRIBUTED = setBool true;
> +  env = rec {

Thanks for the contribution ofc ;)
