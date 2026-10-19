From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Mon, 19 Oct 2026 16:12:22 +0000
Message-ID: <536923.rc4316111079@nixpkgs.nixlore.dev>
In-Reply-To: <536923.rc4111344187@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.rc4111344187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r4316111079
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

It does need to be there! I put in a comment explaining. Nominatim policy requires specifying a user agent. without it we get 403 error and can't download the files.
