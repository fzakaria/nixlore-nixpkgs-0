From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 16:46:53 +0000
Message-ID: <519148.rc3236004648@nixpkgs.nixlore.dev>
In-Reply-To: <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3236004648
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -188,33 +172,7 @@ in
> [...]
> -          isSystemUser = true;
> -          uid = 60578 + i;
> -          group = "gdm";
> -          home = "/run/gdm-${toString i}";
> -        }
> -      ))
> -    ];
> +    services.userdbd.enable = true;

This could perhaps use a comment, and I wonder if we shouldn’t put this in `nixos/modules/services/desktop-managers/gnome.nix` instead/as well?

I suppose it’d have to be “as well”, since you can use GDM without GNOME. But it seems plausible that other GNOME components will begin to want this too, as they move off AccountsService, if they haven’t already. `nixos/modules/services/desktop-managers/gnome.nix` sets `services.accounts-daemon.enable` – not sure if that’s still required, I don’t know what the status of the migration is.
