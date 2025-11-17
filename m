From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 21:38:36 +0000
Message-ID: <456989.rc2535589154@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533194826@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533194826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2535589154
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

> ```diff
> +            attrsOf (oneOf [
>                atomType
> -              (attrsOf (listOf (attrsOf atomType)))
> -            ];
> +              (listOf (attrsOf atomType))
> +            ]);
>  
> ```

Thanks!

> ```diff
> +            ++ lib.optionals (cfg.dataDir == "/var/lib/${name}") [ name ]
> ```

Doesn't it mean you still depend on a `dataDir` configuration value? I thought you wish to get rid of it in favor of only `state_file` and `sticker_file`.

> ```diff
> +            expectScript = ''
> +              spawn mpd --no-daemon "$env(configFilePath)"
> +              expect {
> +                "exception: Error in \"$env(configFilePath)\"" {
> +                  puts "Config file invalid\n"
> +                  exit 1
> +                }
> +                "exception:" {
> +                  exit 0
> +                }
> +              }
> +            '';
> +
> +            configFile = configContent;
> +            passAsFile = [
> +              "expectScript"
> +              "configFile"
> +            ];
> +
> +            doCheck = true;
> +            nativeCheckInputs = [
> +              pkgs.expect
> +              pkgs.mpd
> +            ];
> +            checkPhase = ''
> +              runHook preCheckPhase
> +              expect -f "$expectScriptPath"
> +              runHook postCheckPhase
> +            '';
> +
> +            installPhase = ''
> +              runHook preCheckPhase
> +              install -Dm444 "$configFilePath" "$out"
> +              runHook postCheckPhase
> +            '';
> ```

Nice! I used your `expectScript` and used `pkgs.writeTextFile` instead of `pkgs.writeText`, which allows specifying `checkPhase` and the other `derivationArgs`.

> ```diff
> +            renderNonBlock = k: v: ''${k} "${if builtins.isBool v then lib.boolToYesNo v else toString v}"'';
> +            renderBlock = n: v: ''
> +              ${n} {
> +              ${lib.concatMapStringsSep "\n" (l: "    " + l) (lib.mapAttrsToList renderNonBlock v)}
> +              }
> +            '';
> ```

This seems perfectly fine, but I hope you'd forgive me for not incorporating these signatures.

> ```diff
> +      decoder = lib.mkIf cfg.fluidsynth [
> +        {
> +          plugin = "fluidsynth";
> +          soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
> +        }
> +      ];
> +    };
> ```

Are you sure this works better then my code? It seems that defining multiple decoders along with `services.mpd.fluidsynth`? Why not handle `cfg.fluidsynth` before processing the blocks?

> ```diff
> -          autio_output = [
> +          audio_output = [
> ```

Thanks!

> * Move the `atomType` down to where it is used

(EDITED) I _have_ incorporated this change, thanks too!

> * Move the file config file derivation down to around where it is used.

(EDITED) I haven't incorporated _this_ change, to make the diff as small as possible.
