From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sat, 11 Jul 2026 11:50:07 +0000
Message-ID: <513484.rc3564077508@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3564077508
X-GitHub-Login: jtojnar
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

Same here.
