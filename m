From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add entry management
Date: Wed, 30 Sep 2026 05:57:27 +0000
Message-ID: <568179.rc4141251034@nixpkgs.nixlore.dev>
In-Reply-To: <568179.rc4137946921@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev> <568179.rc4137946921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179#discussion_r4141251034
X-GitHub-Login: c2fc2f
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

My initial idea was to use `pkgs.linkFarm` to create the migration folder, but I thought it might be a bit too restrictive. I figured people might want to add files manually, hence this workaround (but I agree with you that a `pkgs.linkFarm` would be better, and if you think we should go that route, I'm fine with it)
