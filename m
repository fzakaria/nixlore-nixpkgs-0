From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 08:24:55 +0000
Message-ID: <456989.rc2533129134@nixpkgs.nixlore.dev>
In-Reply-To: <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2533129134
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

I think the logic here would be a bit clearer if these defaults were set through `config` instead, and have this part only be the config generation logic.
