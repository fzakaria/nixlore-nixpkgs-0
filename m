From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Wed, 18 Nov 2026 14:12:03 +0000
Message-ID: <589518.rc4615310591@nixpkgs.nixlore.dev>
In-Reply-To: <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev> <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518#discussion_r4615310591
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
> @@ -1,24 +1,50 @@
> [...]
> +  uutf,
> +  uucp,
> +  dune-build-info,
> +  ppx_expect,
>  }:
>  
> -buildDunePackage (finalAttrs: {
> +buildDunePackage (finalAttrs: rec {

This `rec` here is very suspicious: recursion is already available through `finalAttrs`.
