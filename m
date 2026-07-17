From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Fri, 17 Jul 2026 07:09:26 +0000
Message-ID: <536923.rc3601099179@nixpkgs.nixlore.dev>
In-Reply-To: <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3601099179
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -279,6 +362,126 @@ in
> [...]
> +                  echo ">>> ${mapName}: No existing data found. Importing fresh map."
> +
> +                  echo ">>> ${mapName}: Downloading the initial map (this can take some time)"
> +                  curl --silent --show-error -L -o map.osm.pbf "${mapUrl}"
> +
> +                  echo ">>> ${mapName}: Importing the initial map (this can take a lot of time!)"
> +                  nominatim import --continue import-from-file --project-dir "$STATE_DIRECTORY" --osm-file map.osm.pbf
> +                  rm map.osm.pbf

What about using `trap` to make sure e`map.osm.pbf` will be removed even when script crashes ?
