From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 11:59:52 +0000
Message-ID: <456989.rc2533793302@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533194826@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533194826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2533793302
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

> It would be kinda cool if we could validate this file. Maybe it's possible to run mpd with the config file through gnu expect in the nix sandbox during a check phase, and see if it throws a config-related error.

That indeed sounds cool, but I think it requires IFD. Do you have an example where this is being done in a different module?
