From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Fri, 03 Oct 2025 19:08:57 +0000
Message-ID: <448069.rc2403078741@nixpkgs.nixlore.dev>
In-Reply-To: <448069.rc2401315311@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev> <448069.rc2401315311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#discussion_r2403078741
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
> @@ -7,6 +7,89 @@
> [...]
> +    final: prev: {
> +      linuxKernel = prev.linuxKernel // {
> +        kernelPackagesExtensions = prev.linuxKernel.kernelPackagesExtensions ++ [
> +          (
> +            finalKernelPackage: _:
> +            let
> +              inherit (finalKernelPackage) kernel;
> +            in

Attribute set unpacking is less lazy than an attribute set lookup from what I remember, so that could be part of it. Haven't looked too deeply into what's being done here though!
