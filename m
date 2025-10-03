From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Fri, 03 Oct 2025 16:59:45 +0000
Message-ID: <448069.rc2402662046@nixpkgs.nixlore.dev>
In-Reply-To: <448069.rc2401315311@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev> <448069.rc2401315311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#discussion_r2402662046
X-GitHub-Login: elliotberman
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

I tried this, but Nix eval appears to hang forever when I do that. Chatting with some folks I know offline for my learning.
