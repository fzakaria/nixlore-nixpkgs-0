From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 06 Nov 2026 10:24:11 +0000
Message-ID: <583190.rc4491408213@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4485979149@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4485979149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4491408213
X-GitHub-Login: arntanguy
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

It works my main laptop, this was occurring on a 4K 13 inch display. I'll try your patch on it once you have it.
