From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 26 Jul 2026 21:02:37 +0000
Message-ID: <508608.rc3653426421@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3653426421
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -181,24 +232,76 @@ in
> [...]
> +            ))
> +          ];
>          };
>        };
> +
> +      # Seed sub{u,g}id once from update-users-groups.pl state, no-op on
> +      # fresh installs.
> +      services.userborn-import-auto-subuid-map = lib.mkIf (!cfg.static && cfg.importLegacyState) {

I would move this cfg.static condition to the default of the importLegacyState option. It's then simpler to reason about.
