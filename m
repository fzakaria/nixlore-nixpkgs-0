From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ethercat: add myself as maintainer, fix license, add kernel modules
Date: Wed, 27 May 2026 15:39:22 +0000
Message-ID: <522126.rc3311955506@nixpkgs.nixlore.dev>
In-Reply-To: <522126.rc3311328877@nixpkgs.nixlore.dev>
References: <522126@nixpkgs.nixlore.dev> <522126.rc3311328877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522126#discussion_r3311955506
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/kernel-module.nix b/pkgs/by-name/et/ethercat/kernel-module.nix
> @@ -0,0 +1,67 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  kernelModuleMakeFlags,
> +  kernel,
> +}:
> +let
> +  extraSupportedKernel = lib.elem (lib.versions.majorMinor kernel.version) [

Aside from a generic driver there are special drivers for specific NICs (for example `r8139`, `r8169`, `e100`, `e1000`, `e1000e`) which are only available for these kernel versions
