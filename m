From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 15:44:40 +0000
Message-ID: <456989.rc2534593565@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533129134@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533129134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2534593565
X-GitHub-Login: h7x4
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

> I too was thinking about this, but the problem is that the serviceConfig.StateDirectory uses this dataDir, and I'm afraid to break configs that depend on permissions there etc. If you have an idea how to do this smoothly, it'd be nice.

To be honest I didn't quite understand the relation to `StateDirectory` here. The suggestion was to set the defaults by setting `servives.mpd.settings` in `config`, and I don't see how it would change the logic much from adding the defaults in the config file expression instead. Maybe we were talking past each other.

Posted a related patch in the other comment with the concrete suggestion :)
