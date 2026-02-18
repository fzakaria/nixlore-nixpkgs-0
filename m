From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch*: move env variables into env for structuredAttrs
Date: Wed, 18 Feb 2026 22:50:24 +0000
Message-ID: <491399.rc2824826399@nixpkgs.nixlore.dev>
In-Reply-To: <491399.rc2824785201@nixpkgs.nixlore.dev>
References: <491399@nixpkgs.nixlore.dev> <491399.rc2824785201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491399#discussion_r2824826399
X-GitHub-Login: SFrijters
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

Thanks for the review. Didn't know the of `lib.fix` pattern and I didn't use `finalAttrs` originally because the derivation itself was also still `rec`-based, but we can change that too - should still be zero rebuilds after the new commit.
