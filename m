From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gdal: init at 0.11.0
Date: Mon, 29 Dec 2025 14:43:50 +0000
Message-ID: <474700.rc2651125981@nixpkgs.nixlore.dev>
In-Reply-To: <474700.rc2650564188@nixpkgs.nixlore.dev>
References: <474700@nixpkgs.nixlore.dev> <474700.rc2650564188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474700#discussion_r2651125981
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gdal/default.nix b/pkgs/development/ocaml-modules/gdal/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  buildDunePackage,
> +  ctypes-foreign,
> +  fetchFromGitHub,
> +  lib,
> +  pkgs,

I tried that, but this won't work. This leads to an infinite recursion, as that "gdal" does not refer to the "pkgs.gdal" C library, but to our very own "pkgs.ocamlPackages.gdal".

I also considered renaming ocamlPackages.gdal to e.g. ocamlPackages.ocaml-gdal, but then the dune library stanza "(libraries gdal)" no longer matches the Nixpkgs package name.

I'm open to any suggestions on how to resolve that name clash, and I'm indeed curious if there is already some community consensus on how to deal with those types of name clashes in general.
