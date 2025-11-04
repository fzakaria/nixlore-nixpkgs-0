From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Tue, 04 Nov 2025 21:01:49 +0000
Message-ID: <458540.rc2492037468@nixpkgs.nixlore.dev>
In-Reply-To: <458540.patch.b3bd938d3d5b@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev> <458540.patch.b3bd938d3d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#discussion_r2492037468
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/vhba.nix b/pkgs/applications/emulators/cdemu/vhba.nix
> @@ -6,12 +6,12 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "vhba";
>    version = "20250329";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/cdemu/vhba-module-${version}.tar.xz";
> +    url = "mirror://sourceforge/cdemu/vhba-module-${finalAttrs.version}.tar.xz";

If we're moving everything else into `by-name`, I think the `vhba` kernel module should live in the `cdemu-daemon` folder, since that's the package that directly uses it.
