From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: 2.1.3 -> 2.1.4, additional desktop entries
Date: Mon, 08 Dec 2025 15:22:55 +0000
Message-ID: <467641.rc2599042427@nixpkgs.nixlore.dev>
In-Reply-To: <467641.patch.2cf19918ced0@nixpkgs.nixlore.dev>
References: <467641@nixpkgs.nixlore.dev> <467641.patch.2cf19918ced0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467641#discussion_r2599042427
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
> @@ -68,21 +68,58 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        icon = "sunvox";
> +        categories = [
> +          "AudioVideo"
> +          "Audio"
> +          "Midi"
> +        ];
> +      })
> +    ];

This is way too redundant. Could we handle this via a function please?

```suggestion
  desktopItems =
    let
      sunvoxDesktop = variant: makeDesktopItem {
        name = "sunvox" + lib.optionalString (variant != null) "-${lib.strings.toLower variant}";
        exec = "sunvox" + lib.optionalString (variant != null) "_${lib.strings.toLower variant}";
        desktopName = "SunVox" + lib.optionalString (variant != null) " (${variant})";
        genericName = "Modular Synthesizer";
        comment = "Modular synthesizer with pattern-based sequencer";
        icon = "sunvox";
        categories = [
          "AudioVideo"
          "Audio"
          "Midi"
        ];
      };
    in
    lib.optionals stdenv.hostPlatform.isLinux (
      [
        (sunvoxDesktop null)
      ]
      ++ lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64) [
        (sunvoxDesktop "OpenGL")
      ]
      ++ lib.optionals (stdenv.hostPlatform.isi686) [
        (sunvoxDesktop "LoFi")
      ]
    );
```

(Untested, and likely needs a run of `nixfmt`)
