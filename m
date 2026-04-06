From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add D-Bus policy to access wpa_supplicant
Date: Mon, 06 Apr 2026 09:34:52 +0000
Message-ID: <482749.rc3038809269@nixpkgs.nixlore.dev>
In-Reply-To: <482749.rc2899638152@nixpkgs.nixlore.dev>
References: <482749@nixpkgs.nixlore.dev> <482749.rc2899638152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482749#discussion_r3038809269
X-GitHub-Login: domenkozar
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

I don't have the original error message anymore, but when geoclue tries to query wpa_supplicant for a scan of networks to determine location it returns an policy error and fallsback to geoip reverse lookup (which is often inaccurate).
