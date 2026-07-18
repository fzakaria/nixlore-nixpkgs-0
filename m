From: "oati" <oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig 2.18: breaks Chromium font selection
Date: Sat, 18 Jul 2026 22:45:42 +0000
Message-ID: <541553.c5013219514@nixpkgs.nixlore.dev>
In-Reply-To: <541553@nixpkgs.nixlore.dev>
References: <541553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541553#issuecomment-5013219514
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your fix did not work for me.

Here's what I ended up doing:
```nix
  fonts = {
    # defaulted to true by many desktop environments
    # enabling this breaks default font aliases for electron
    # since Liberation fonts capture hardcoded Arial / Times New Roman defaults
    # through 30-metric-aliases.conf
    enableDefaultPackages = false;

    # X11 fonts
    fontDir.enable = true;

    packages = [
      pkgs.monaspace
      pkgs.lexend
      pkgs.nerd-fonts.symbols-only
      pkgs.noto-fonts-color-emoji

      # unicode fallback
      pkgs.noto-fonts
      pkgs.noto-fonts-cjk-sans
    ];

    fontconfig = {
      # workaround to use strong bindings for default fonts
      # defaultFonts uses binding="same"
      # fontconfig >= 2.18 causes this to inherit weak bindings in some contexts
      # which ranks below the (incorrect) name-based generic-family guesses in 48-guessfamily.conf
      # see https://github.com/NixOS/nixpkgs/issues/541553
      defaultFonts = {
        monospace = [ ];
        sansSerif = [ ];
        serif = [ ];
        emoji = [ ];
      };

      aliases =
        let
          defaultFonts = {
            monospace = [
              "Monaspace Neon Frozen"
              "Symbols Nerd Font Mono"
              "Noto Sans Mono"
            ];
            sans-serif = [
              "Lexend"
              "Noto Sans"
            ];
            serif = [
              "Lexend"
              "Noto Sans"
            ];
            emoji = [ "Noto Color Emoji" ];
          };
        in
        builtins.mapAttrs (name: value: {
          binding = "strong";
          prefer = value;
        }) defaultFonts;
    };
  };
```
