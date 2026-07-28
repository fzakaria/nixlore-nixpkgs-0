From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Tue, 28 Jul 2026 10:20:11 +0000
Message-ID: <536923.rc3664700840@nixpkgs.nixlore.dev>
In-Reply-To: <536923.rc3601005146@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.rc3601005146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3664700840
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -72,6 +73,89 @@ in
> [...]
> +      secondaryUrl = lib.mkOption {
> +        type = lib.types.str;
> +        default = "https://nominatim.org/data/wikimedia-secondary-importance.sql.gz";
> +        description = ''
> +          Url for the secondary importance data.
> +        '';
> +      };
> +      startAt = lib.mkOption {

I had it this way originally, and I like the symmetry with `cfg.updates` (or `cfg.maps.updates` if we figure out how to make that work), but then I couldn't figure out what `importanceData.updates.enable` **does** that's not already done by `importanceData.enable`
