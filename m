From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Tue, 18 Nov 2025 16:16:26 +0000
Message-ID: <456989.rc2538838738@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533194826@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533194826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2538838738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -12,46 +12,60 @@ let
> [...]
> -    ''}
> -
> -    ${lib.optionalString (cfg.credentials != [ ]) (credentialsPlaceholder cfg.credentials)}
> -
> -    ${cfg.extraConfig}
> -  '';
> +    ];
> +  mpdConf = pkgs.writeText "mpd.conf" (

With regards to the way the `decoder` blocks are assigned in this idea:

> ```diff
>    config = lib.mkIf cfg.enable {
> +    services.mpd.settings = {
> +      state_file = lib.mkDefault "${cfg.dataDir}/state";
> +      sticker_file = lib.mkDefault "${cfg.dataDir}/sticker.sql";
> +      decoder = lib.mkIf cfg.fluidsynth [
> +        {
> +          plugin = "fluidsynth";
> +          soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
> +        }
> +      ];
> +    };
> ```

@h7x4 I'm afraid I don't feel comfortable writing this, as I don't truly understand how the `decoder` is being set really... I will probably become the main maintainer of this module in the near future so I think it'll be better that everything will be intuitive for me there.

As for the `cfg.dataDir`, I too think we don't understand each other: What I thought you suggested initially, was to ditch `cfg.dataDir` in favor of two new settings `state_file` and `sticker_file`. If I understand you correctly, what you _are_ suggesting is to allow the users to manually specify the `{state,sticker}_file`s, but I think that even now this is supported thanks to:

https://github.com/doronbehar/nixpkgs/blob/2d289d10a1c5813716d1fb469fc62a33e15367fc/nixos/modules/services/audio/mpd.nix#L57-L63
