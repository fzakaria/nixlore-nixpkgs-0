From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Tue, 28 Jul 2026 11:06:42 +0000
Message-ID: <536923.rc3664968524@nixpkgs.nixlore.dev>
In-Reply-To: <536923.rc3601110417@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.rc3601110417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3664968524
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -279,6 +362,126 @@ in
> [...]
> +              '';
> +          in
> +          ''
> +            set -euo pipefail
> +
> +            nominatim --version
> +
> +            (flock -n 9 || ( echo "failed to acquire lock" && exit 1 ) # Don't try to update map data and importance files at the same time

Good question. From the `nominatim refresh` [man page](https://man.archlinux.org/man/extra/nominatim/nominatim.1.en#nominatim~7):

> Warning: the 'update' command must not be run in parallel with other update commands like 'replication' or 'add-data'.

Not sure why it's referring to it as `update` rather than `refresh`. Maybe the name got changed.
