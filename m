From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Fri, 17 Jul 2026 07:06:03 +0000
Message-ID: <536923.rc3601079683@nixpkgs.nixlore.dev>
In-Reply-To: <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3601079683
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -279,6 +362,126 @@ in
> [...]
> +              {
> +                enable,
> +                mapUrl,
> +                replicationUrl,
> +              }:
> +              lib.optionalString enable ''
> +                cd "$STATE_DIRECTORY"
> +                mkdir -p "${mapName}"

I think it might be better to create some `import-map-data/<name>` subdirectory in `STATE_DIRECTORY` to separate those files better.
