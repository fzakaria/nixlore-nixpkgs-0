From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 18 Sep 2025 20:44:15 +0000
Message-ID: <427528.rc2361153942@nixpkgs.nixlore.dev>
In-Reply-To: <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2361153942
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -122,32 +105,100 @@ let
> [...]
> +          "/etc/wpa_supplicant" # to write wpa_supplicant.conf{,.tmp}
> +          "/run/wpa_supplicant" # to make control sockets
> +          # to set up interfaces
> +          "/proc/sys/net"
> +          "/dev/rfkill"
> +        ]
> +        ++ lib.optional cfg.dbusControlled "/run/dbus"
> +        ++ lib.optional cfg.allowAuxiliaryImperativeNetworks "/etc/wpa_supplicant";

`/etc/wpa_supplicant` is already defined up in line 128 unconditionally. Should this be removed or the one above for proper operation?

Or shouldn't `BindPaths` actually only contain `/etc/wpa_supplicant/imperative.conf` if `cfg.allowAuxiliaryImperativeNetworks`?
