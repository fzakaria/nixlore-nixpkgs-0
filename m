From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Tue, 02 Jun 2026 10:02:16 +0000
Message-ID: <523948.rc3340321534@nixpkgs.nixlore.dev>
In-Reply-To: <523948.patch.2b2b69cc17df@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev> <523948.patch.2b2b69cc17df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#discussion_r3340321534
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -455,6 +455,28 @@ in
> [...]
> +                  ''
> +                    PATH                    DEFAULT="''${PATH}:${pkgs.gnome-session}/bin"
> +                    XDG_DATA_DIRS           DEFAULT="''${XDG_DATA_DIRS}:${env.XDG_DATA_DIRS}"
> +                    GDM_X_SERVER_EXTRA_ARGS DEFAULT="${env.GDM_X_SERVER_EXTRA_ARGS}"
> +                  ''
> +                  + lib.optionalString (xSessionWrapper != null) ''
> +                    GDM_X_SESSION_WRAPPER   DEFAULT="${env.GDM_X_SESSION_WRAPPER}"
> +                  ''

I'm pretty sure that these are not needed since the GDM greeter session is now wayland-only?

There is already a nixos-specific patch to GDM to forward these envs into the actual desktop sessions, which can still be X11.
