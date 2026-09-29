From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add entry management
Date: Tue, 29 Sep 2026 20:23:06 +0000
Message-ID: <568179.rc4137946921@nixpkgs.nixlore.dev>
In-Reply-To: <568179.patch.feb3f3191572@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev> <568179.patch.feb3f3191572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179#discussion_r4137946921
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -964,7 +1016,31 @@ in
> [...]
> +                  coreutils
> +                ];
> +                text = ''
> +                  MIGRATION_DIR="${cfg.server.settings.migration_path}"
> +
> +                  mkdir -p "$MIGRATION_DIR"
> +
> +                  find "$MIGRATION_DIR" -maxdepth 1 -type l -lname '/nix/store/*' -delete

This seems a bit hackish, when we could in theory create a nix store path for the whole set. We could even set that path into migration_path.

Were you wanting/expecting to have unmanaged files in this dir?
