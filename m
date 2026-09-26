From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Sat, 26 Sep 2026 12:15:10 +0000
Message-ID: <536923.rc4111336342@nixpkgs.nixlore.dev>
In-Reply-To: <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r4111336342
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -279,6 +362,133 @@ in
> [...]
> +                cd "import-map-data/${mapName}"
> +                export NOMINATIM_REPLICATION_URL="${replicationUrl}"
> +
> +                if [[ ! -f ./initial-setup-done ]]; then
> +                  echo ">>> ${mapName}: No existing data found. Importing fresh map."
> +
> +                  echo ">>> ${mapName}: Downloading the initial map (this can take some time)"
> +                  curl --silent --show-error -L -o map.osm.pbf "${mapUrl}"

```suggestion
                  curl --silent --show-error --location --output map.osm.pbf "${mapUrl}"
```
