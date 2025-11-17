From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 09:50:29 +0000
Message-ID: <456989.rc2533417142@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533102516@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533102516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2533417142
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,49 +117,136 @@ in
> [...]
> +        description = "Configuration for MPD.";
>        };
>  
> -      dbFile = lib.mkOption {
> -        type = lib.types.nullOr lib.types.str;
> -        default = "${cfg.dataDir}/tag_cache";
> -        defaultText = lib.literalExpression ''"''${dataDir}/tag_cache"'';
> +      blocks = lib.mkOption {

> Maybe it would be simpler and more in line with the RFC42 idea to just allow `listOf (attrsOf <atomType>)` in the `freeformType`, and then the key for the list would be the `mpd_key`?

That's a great idea! I'm working on it now.
