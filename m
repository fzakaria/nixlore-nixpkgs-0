From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Tue, 16 Jun 2026 12:30:39 +0000
Message-ID: <513484.rc3420686247@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3420686247
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -265,19 +302,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    # Needed when running GIMP during the build.
> +    BABL_PATH = "${babl}/lib/babl-0.1";
> +    GEGL_PATH = "${gegl}/lib/gegl-0.4";
> +
> +    # Needed so GIMP uses the loader cache from the local librsvg override.
> +    GDK_PIXBUF_MODULE_FILE = "${librsvgForGimp}/${gdk-pixbuf.binaryDir}/loaders.cache";

Is this still needed if we don't override locally?
