From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Fri, 17 Jul 2026 06:53:39 +0000
Message-ID: <536923.rc3601005146@nixpkgs.nixlore.dev>
In-Reply-To: <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3601005146
X-GitHub-Login: imincik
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

I suggest to move `importanceData.startAt` to  `importanceData.updates.startAt` and add `importanceData.updates.enable`
