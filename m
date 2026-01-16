From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: move "generic" DM unit to its own option set
Date: Fri, 16 Jan 2026 10:25:16 +0000
Message-ID: <480050.rc2697911479@nixpkgs.nixlore.dev>
In-Reply-To: <480050.patch.e49259f4897c@nixpkgs.nixlore.dev>
References: <480050@nixpkgs.nixlore.dev> <480050.patch.e49259f4897c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480050#discussion_r2697911479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -217,27 +217,30 @@ in
> [...]
> +            gdm # for gnome-login.session
> +            config.services.displayManager.sessionData.desktops
> +            pkgs.gnome-control-center # for accessibility icon
> +            pkgs.adwaita-icon-theme
> +            pkgs.hicolor-icon-theme # empty icon theme as a base
> +          ];
> +        }
> +        // lib.optionalAttrs (xSessionWrapper != null) {

This should use lib.mkMerge to properly use the module system.
