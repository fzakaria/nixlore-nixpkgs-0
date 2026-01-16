From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Fri, 16 Jan 2026 00:41:55 +0000
Message-ID: <479797.rc2696457663@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#discussion_r2696457663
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

Can we use mkMerge instead?
