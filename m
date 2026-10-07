From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Wed, 07 Oct 2026 23:38:48 +0000
Message-ID: <536923.rc4213120552@nixpkgs.nixlore.dev>
In-Reply-To: <536923.rc4111344187@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.rc4111344187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r4213120552
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -279,6 +362,133 @@ in
> [...]
> +            mkdir -p "$STATE_DIRECTORY/import-importance-data"
> +
> +            TRAP 'rm -rf $STATE_DIRECTORY/import-importance-data/*' EXIT
> +
> +            cd "$STATE_DIRECTORY/import-importance-data"
> +
> +            echo ">>> downloading wikimedia importance files"
> +            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "wikimedia-importance.sql.gz"

my guess is no, but I will double check before removing.
