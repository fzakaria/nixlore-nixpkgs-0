From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Tue, 02 Jun 2026 11:07:16 +0000
Message-ID: <523948.rc3340698876@nixpkgs.nixlore.dev>
In-Reply-To: <523948.rc3340321534@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev> <523948.rc3340321534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#discussion_r3340698876
X-GitHub-Login: nekowinston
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

can confirm that i'm still seeing
```
Jun 02 11:05:36 nixos gdm-launch-environment][1247]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS= -verbose -config /nix/store/dbd22ji01gcdq7gdh4sibaf21xhwdgn3-xserver.conf -xkbdir /nix/store/70naj3m24b7ynbzv211q50hlq4cmsv51-xkeyboard-config-2.47/etc/X11/xkb -logfile /dev/null -nolisten tcp
```
on a VM with gdm+i3 without this.
