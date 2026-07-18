From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sat, 18 Jul 2026 11:15:24 +0000
Message-ID: <508608.rc3608239089@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3608239089
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -181,22 +238,56 @@ in
> [...]
> +          ];
> +        };
> +      };
> +
> +      # One-shot seed of sub{u,g}id from update-users-groups.pl's state so
> +      # that allocations made by the perl script survive the switch to
> +      # userborn. Gated by ConditionPathExists, no-op on fresh installs.
> +      services.userborn-import-auto-subuid-map = lib.mkIf (!cfg.static) {

Just like with the other PR, this needs to be disableable. Even if it is only conditionally started, I don't want this to be part of the mandatory closure when you use Userborn. New systems shouldn't need to carry this.
