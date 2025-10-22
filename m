From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Wed, 22 Oct 2025 07:38:39 +0000
Message-ID: <454213.rc2450719687@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2450685710@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2450685710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2450719687
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,83 @@
> [...]
> +in
> +{
> +  options.services.bentopdf = {
> +    enable = lib.mkEnableOption "bentopdf, a privacy-first PDF toolkit";
> +
> +    package = lib.mkPackageOption pkgs "bentopdf" {
> +      extraDescription = ''
> +        Set this to `pkgs.bentopdf.simple` to use a version of the default `pkgs.bentopdf` package with all marketing, socials, etc. removed.

The community have no common convention where to put the variant attribute.

This is commonly done in all-packages.nix. (if you want the prebuilt binary)

But i think adding example of how to avoid branding by overrideAttrs is sufficient.
