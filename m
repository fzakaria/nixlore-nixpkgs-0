From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfml: 3.0.0 -> 3.0.1, build shared, fix audio
Date: Sat, 19 Jul 2025 22:40:21 +0000
Message-ID: <426742.rc2217493067@nixpkgs.nixlore.dev>
In-Reply-To: <426742.patch.50e30b4b6902@nixpkgs.nixlore.dev>
References: <426742@nixpkgs.nixlore.dev> <426742.patch.50e30b4b6902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426742#discussion_r2217493067
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
> @@ -62,12 +66,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    # FIXME: Unvendor miniaudio and move these deps there
> +    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" (
> +      lib.makeLibraryPath [
> +        libpulseaudio
> +        libjack2
> +        alsa-lib
> +        sndio

Nit: it would be better to have these sorted.
