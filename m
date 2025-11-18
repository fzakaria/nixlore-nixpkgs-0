From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Tue, 18 Nov 2025 00:53:07 +0000
Message-ID: <456989.rc2535965144@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533194826@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533194826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2535965144
X-GitHub-Login: h7x4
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

>> ```diff
>> +            ++ lib.optionals (cfg.dataDir == "/var/lib/${name}") [ name ]
>> ```
>
> Doesn't it mean you still depend on a `dataDir` configuration value? I thought you
> wish to get rid of it in favor of only `state_file` and `sticker_file`.

I think this piece of code is only part of the diff due to the indent. I wasn't trying to get rid of `dataDir` - rather I was trying to separate the default values of `state_file`, `sticker_file` and the fluid synth decoder from the code that renders the config file.

>> ```diff
>> +      decoder = lib.mkIf cfg.fluidsynth [
>> +        {
>> +          plugin = "fluidsynth";
>> +          soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/>FluidR3_GM2-2.sf2";
>> +        }
>> +      ];
>> +    };
>> ```
>
> Are you sure this works better then my code? It seems that defining multiple decoders
>along with `services.mpd.fluidsynth`? Why not handle `cfg.fluidsynth` before
> processing the blocks?

Same thing here, this is just moving this piece of code out of the config rendering step to make it cleaner. The only intended effect is to enhance code readability, so I'm not sure I'd say it "works better".

```nix
  fluidsynthBlock = [
    {
      plugin = "fluidsynth";
      soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
    }
  ];
  blocks =
    pureBlockSettings
    // lib.optionalAttrs cfg.fluidsynth {
      decoder = (pureBlockSettings.decoder or [ ]) ++ fluidsynthBlock;
    };
```

The result should be the exact same, it's just that the values are passed through `services.mpd.settings` instead of being added alongside `services.mpd.settings`. `state_file` and `sticker_file` is still overridable by the user setting them themselves, and if the user sets `services.mpd.settings.decoder` the module system should merge the lists (similarly to before the change).

The config file generator will then be able to just assume that these values are already present in `settings` and can be written solely with config rendering in mind, instead of having to add these values in the middle of the expression.

Whether or not the `state_file` and `sticker_file` refers to `dataDir` shouldn't really have any effect on this, which is why I'm a bit confused. I think we might be talking about two different things?
