From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Wed, 18 Nov 2026 14:48:51 +0000
Message-ID: <589518.rc4615844720@nixpkgs.nixlore.dev>
In-Reply-To: <589518.rc4615310591@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev> <589518.rc4615310591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518#discussion_r4615844720
X-GitHub-Login: GirardR1006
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

Indeed, fixed that. Had to remove the `minimalOCamlVersion` to reach fixpoint with `finalAttrs`, I don't know how much this is critical, else I would like some guidance on how to implement that properly.
