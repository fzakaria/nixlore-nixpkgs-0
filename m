From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Sun, 28 Sep 2025 15:00:25 +0000
Message-ID: <427528.rc2386046979@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2361153942@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2361153942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2386046979
X-GitHub-Login: rnhmjoj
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

I don't remember why I added this, probably it was from before I moved the files under `/etc/wpa_supplicant/`.
Anyway, it doesn't seem to be needed anymore.
