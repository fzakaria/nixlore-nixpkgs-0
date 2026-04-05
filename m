From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add D-Bus policy to access wpa_supplicant
Date: Sun, 05 Apr 2026 23:06:38 +0000
Message-ID: <482749.rc3037471125@nixpkgs.nixlore.dev>
In-Reply-To: <482749.rc2899638152@nixpkgs.nixlore.dev>
References: <482749@nixpkgs.nixlore.dev> <482749.rc2899638152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482749#discussion_r3037471125
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -254,7 +254,27 @@ in
> [...]
> +            "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
> +            "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
> +          <busconfig>
> +            <policy user="geoclue">
> +              <allow send_destination="fi.w1.wpa_supplicant1"/>
> +              <allow receive_sender="fi.w1.wpa_supplicant1"/>
> +            </policy>
> +          </busconfig>

We /are/ using that already, that's what `services.dbus.package = [cfg.package]` does.

Or is supposed to be doing.

@domenkozar which requests are being blocked, and what does this rule allow?

The rules shipped and enabled [haven't changed since 2018](https://gitlab.freedesktop.org/geoclue/geoclue/-/blob/master/data/org.freedesktop.GeoClue2.conf.in?ref_type=heads), and I doubt if these were incomplete there wouldn't have been other distros reporting it...
