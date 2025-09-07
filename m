From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Sun, 07 Sep 2025 14:21:01 +0000
Message-ID: <440932.rc2328705179@nixpkgs.nixlore.dev>
In-Reply-To: <440932.patch.e3a82366de1d@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev> <440932.patch.e3a82366de1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#discussion_r2328705179
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1330,6 +1330,21 @@ in
> [...]
> +        assertion =
> +          let
> +            wirelessEnabled = config.networking.wireless.enable;
> +            wirelessInterfaces = config.networking.wireless.interfaces;
> +            hostapdInterfaces = lib.attrNames cfg.radios;
> +            hasInterfaceConflict = lib.intersectLists hostapdInterfaces wirelessInterfaces != [ ];
> +          in
> +          !wirelessEnabled || (wirelessInterfaces != [ ] && !hasInterfaceConflict);

Can we add a note to `wirelessInterfaces != [ ]`? I think it's not trivial to understand just from reading this that wpa_supplicant will match all interfaces if the list is empty.
