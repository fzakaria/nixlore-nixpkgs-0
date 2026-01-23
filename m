From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aseprite: add darwin support
Date: Fri, 23 Jan 2026 00:15:16 +0000
Message-ID: <477632.rc2719123114@nixpkgs.nixlore.dev>
In-Reply-To: <477632.patch.2a86ebb0d220@nixpkgs.nixlore.dev>
References: <477632@nixpkgs.nixlore.dev> <477632.patch.2a86ebb0d220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477632#discussion_r2719123114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -149,6 +157,34 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
> +            "$icons/''${prefix}256.png"
> +        done
> +      fi
> +
> +      # Keep $out/bin clean on Darwin; the bundle lives under $out/Applications.
> +      rmdir "$out/bin" 2>/dev/null || true
> +    ''}
>    '';

```suggestion
   rm -rf "$out"/{include,lib,man}
 '' + lib.optionalString clangStdenv.hostPlatform.isDarwin ''
      install -d "$out/Applications"

      if [ -d "$out/bin/aseprite.app" ]; then
        rm -rf "$out/Applications/Aseprite.app"
        mv "$out/bin/aseprite.app" "$out/Applications/Aseprite.app"
      fi

      # Generate the `.icns` files referenced by Info.plist from the shipped PNGs.
      res="$out/Applications/Aseprite.app/Contents/Resources"
      icons="$res/data/icons"
      if [ -d "$icons" ] && command -v png2icns >/dev/null; then
        for spec in "Aseprite ase" "Document doc" "Extension ext"; do
          set -- $spec
          name="$1"
          prefix="$2"
          png2icns "$res/$name.icns" \
            "$icons/''${prefix}16.png" \
            "$icons/''${prefix}32.png" \
            "$icons/''${prefix}128.png" \
            "$icons/''${prefix}256.png"
        done
      fi

      # Keep $out/bin clean on Darwin; the bundle lives under $out/Applications.
      rmdir "$out/bin" 2>/dev/null || true
 '';
```
