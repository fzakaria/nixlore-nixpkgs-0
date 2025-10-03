From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Fri, 03 Oct 2025 09:13:57 +0000
Message-ID: <448069.rc2401319156@nixpkgs.nixlore.dev>
In-Reply-To: <448069.patch.fa533ecbdf1c@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev> <448069.patch.fa533ecbdf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#discussion_r2401319156
X-GitHub-Login: alyssais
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

Surprising to me that this isn't a .override interface.  Usually when you do a merge of something overridable like this, it means recursive updates won't take place so other stuff won't be overridden properly.
