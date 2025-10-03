From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Fri, 03 Oct 2025 16:24:34 +0000
Message-ID: <448069.rc2402553546@nixpkgs.nixlore.dev>
In-Reply-To: <448069.rc2401319156@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev> <448069.rc2401319156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#discussion_r2402553546
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
> @@ -7,6 +7,89 @@
>  with pkgs.lib;
>  
>  let
> +  patchedPkgs = pkgs.extend (
> +    final: prev: {
> +      linuxKernel = prev.linuxKernel // {

I could also move `kernelPackagesExtenions` to top-level. Considering it's pretty rare to poke inside the linuxKernel attribute itself, I think this makes more sense rather than trying to make linuxKernel extensible? I don't feel strongly about this and I'm happy to go the other way.
