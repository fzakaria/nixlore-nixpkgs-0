From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 05:54:50 +0000
Message-ID: <452315.rc2462593204@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462593204
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -58,4 +33,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    };
> +  makePackages = lib.pipe fonts.fonts [
> +    (builtins.map (font: {
> +      inherit (font) name;
> +      value = makeFont font;
> +    }))
> +    lib.listToAttrs
> +  ];

I have placed all of the `font` and `fonts` related variable extraction in one place here (with the exception of the last `symlinkJoin`) based on have a more verbose function signature for the `makeFont` function to make it clearer what the function depends on.

Instead of hard coding `fonts.fonts` in `makePackages`, I have made it a function that takes  a list of fonts to make packages for instead. This allows us to build subsets of the fonts in an easier way, in my opinion.

Demonstrating that, I have added `allFonts`, `woffFonts` and `noWoffFonts`.
```suggestion
  makePackages =
    filteredFonts:
    lib.listToAttrs (
      map (
        font:
        let
          fontAttrs = rec {
            inherit (fonts) baseUrl fontFamily version;
            inherit (font) variant hash destination;
            inherit meta;
            pname = fontFamily + "-" + variant;
          };
        in
        {
          name = fontAttrs.variant;
          value = makeFont fontAttrs;
        }
      ) filteredFonts
    );
  allFonts = makePackages fonts.fonts;
  woffFonts = makePackages (builtins.filter (f: f.destination == "woff") fonts.fonts);
  noWoffFonts = lib.removeAttrs allFonts (builtins.attrNames woffFonts);
  ];
```
