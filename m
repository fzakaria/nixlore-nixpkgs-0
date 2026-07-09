From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 09 Jul 2026 07:25:07 +0000
Message-ID: <498040.rc3549704517@nixpkgs.nixlore.dev>
In-Reply-To: <498040.r4660798802@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.r4660798802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3549704517
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -367,19 +390,43 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
> +
> +    substituteInPlace tools/build_rust.py \
> +      --replace-fail 'features=["native-tls-vendored"],' ""
>    '';
> 
> +  pythonRelaxDeps = true;
> +
> +  pythonRemoveDeps = [

Here too - would be nice if a comment would justify this.
