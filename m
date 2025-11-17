From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 21:39:46 +0000
Message-ID: <456989.rc2535591954@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533129134@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533129134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2535591954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -12,46 +12,60 @@ let
> [...]
> +      # restart.
> +    ''
> +    + lib.concatStringsSep "\n" (
> +      mkKeyValue (
> +        {
> +          state_file = "${cfg.dataDir}/state";
> +          sticker_file = "${cfg.dataDir}/sticker.sql";
> +        }

> To be honest I didn't quite understand the relation to `StateDirectory` here.

We evaluate `cfg.dataDir` when evaluating `serviceConfig.StateDirectory`... We can continue discuss this downwards.
