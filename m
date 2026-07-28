From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Tue, 28 Jul 2026 10:29:44 +0000
Message-ID: <536923.rc3664758001@nixpkgs.nixlore.dev>
In-Reply-To: <536923.rc3601084666@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.rc3601084666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3664758001
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -279,6 +362,126 @@ in
> [...]
> +              }:
> +              lib.optionalString enable ''
> +                cd "$STATE_DIRECTORY"
> +                mkdir -p "${mapName}"
> +                cd "${mapName}"
> +                export NOMINATIM_REPLICATION_URL="${replicationUrl}"
> +
> +                if [[ ! -f ./initial-setup-done ]]; then

Hmmm good question. I think not, because nominatim / the database don't have awareness of each map as a separate thing. All the information gets dumped into one big collection of data.
