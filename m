From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Mon, 20 Jul 2026 00:10:35 +0000
Message-ID: <513484.rc3611614640@nixpkgs.nixlore.dev>
In-Reply-To: <513484.rc3564077508@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.rc3564077508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3611614640
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -336,14 +397,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        "$out"
> -      ]
> -    }")
> +    gappsWrapperArgs+=(
> +      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +        --set GIMP_NO_WRAPPER 1
> +        --prefix BABL_PATH : "${babl}/lib/babl-0.1"
> +        --prefix GEGL_PATH : "${gegl}/lib/gegl-0.4"

Removed!
