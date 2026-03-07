From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add D-Bus policy to access wpa_supplicant
Date: Sat, 07 Mar 2026 12:36:46 +0000
Message-ID: <482749.rc2899638152@nixpkgs.nixlore.dev>
In-Reply-To: <482749.patch.62483abd3192@nixpkgs.nixlore.dev>
References: <482749@nixpkgs.nixlore.dev> <482749.patch.62483abd3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482749#discussion_r2899638152
X-GitHub-Login: amarshall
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

`$out/share/dbus-1/system.d/org.freedesktop.GeoClue2.conf` already has a similar policy, should we just use that?
