From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate to by-name
Date: Sat, 13 Jun 2026 12:08:35 +0000
Message-ID: <529333.rc3407932209@nixpkgs.nixlore.dev>
In-Reply-To: <529333.patch.5e211460be6e@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev> <529333.patch.5e211460be6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333#discussion_r3407932209
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubicle/package.nix b/pkgs/by-name/cu/cubicle/package.nix
> @@ -4,14 +4,17 @@
> [...]
> -  ocamlPackages,
> +  ocaml-ng,
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
> +in

Ditto. You could put the contents of this let binding in `passthru` so it's overridable.
