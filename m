From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 20:57:31 +0000
Message-ID: <583190.rc4485979149@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4485979149
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  withTriangleSokolExample ? false,
> +}:
> +
> +let
> +  magnumPlugins = magnum-plugins.override (
> +    lib.optionalAttrs withAnimatedGifExample { withStbImageImporter = true; }
> +    # FIXME: Text::FreeTypeFont::fillGlyphCache(): cannot fit 96 glyphs with a total area of 330719 pixels into a cache of size Vector(1024, 512, 1) and Vector(1024, 174, 1) filled so far
> +    // lib.optionalAttrs withArealightsExample { withDdsImporter = true; }

@arntanguy I saw your fork of `magnum-extras` trying to fix this, this is a known issue where the text rendering glyph cache doesn't take high DPI (desktop scaling 2x and higher) into account properly and is too small. The multidraw example and the `magnum-ui-gallery` both likely fail with the same issue, a shitty workaround is to run them with `--magnum-dpi-scaling 1`, it'll cause the window to be too small but it won't crash.

I'll try to solve this properly in the next few days.
