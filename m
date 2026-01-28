From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagemagick: fix cross compile
Date: Wed, 28 Jan 2026 09:46:53 +0000
Message-ID: <474586.rc2735774873@nixpkgs.nixlore.dev>
In-Reply-To: <474586.rc2650908388@nixpkgs.nixlore.dev>
References: <474586@nixpkgs.nixlore.dev> <474586.rc2650908388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474586#discussion_r2735774873
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -173,7 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
>      configDestination=($out/share/ImageMagick-*)
>      grep -v '/nix/store' $dev/lib/ImageMagick-*/config-Q16HDRI/configure.xml > $configDestination/configure.xml
>      for file in "$dev"/bin/*-config; do
> -      substituteInPlace "$file" --replace pkg-config \
> +      substituteInPlace "$file" --replace "$PKG_CONFIG" \

@onny Gentle reminder
