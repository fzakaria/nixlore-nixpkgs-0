From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Fri, 17 Jul 2026 07:14:01 +0000
Message-ID: <536923.rc3601126326@nixpkgs.nixlore.dev>
In-Reply-To: <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3601126326
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -279,6 +362,126 @@ in
> [...]
> +            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
> +            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.secondaryUrl} -o "$STATE_DIRECTORY/secondary_importance.sql.gz"
> +
> +            echo ">>> Refresh data"
> +            nominatim refresh --wiki-data --secondary-importance --importance --project-dir "$STATE_DIRECTORY"
> +
> +            rm "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
> +            rm "$STATE_DIRECTORY/secondary_importance.sql.gz"

Use `trap` to delete those files to make sure they are always deleted.
