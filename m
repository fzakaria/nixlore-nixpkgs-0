From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-pvdrivers: drop
Date: Thu, 28 Aug 2025 23:14:05 +0000
Message-ID: <438007.rc2308744329@nixpkgs.nixlore.dev>
In-Reply-To: <438007.patch.15e895181bc0@nixpkgs.nixlore.dev>
References: <438007@nixpkgs.nixlore.dev> <438007.patch.15e895181bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438007#discussion_r2308744329
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/win-pvdrivers/package.nix b/pkgs/by-name/wi/win-pvdrivers/package.nix
> @@ -1,80 +1,56 @@
> [...]
> -  lib,
> -  stdenvNoCC,
> -  fetchurl,
> -}:
> +{ lib, fetchurl }:
>  
>  let
>    # Upstream versioned download links are broken

Uhhhhhhh why are we packaging this gaping security hole?!?!?

The links weren't broken, they were purposefully removed because they were built by a compromised build server and should be considered unsafe. ([XSN-01](https://lists.xenproject.org/archives/html/xen-announce/2023-07/msg00000.html))

We're also not maintaining this, and this is vulnerable to [XSA-468](https://xenbits.xen.org/xsa/advisory-468.html).

I seriously think this should be dropped, at least until the Xen team somehow has time to spare and we manage a source build of the Windows PV drivers.
