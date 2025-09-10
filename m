From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Wed, 10 Sep 2025 20:36:59 +0000
Message-ID: <440932.rc2337838422@nixpkgs.nixlore.dev>
In-Reply-To: <440932.rc2328703499@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev> <440932.rc2328703499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#discussion_r2337838422
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1330,6 +1330,21 @@ in
> [...]
> +            hostapdInterfaces = lib.attrNames cfg.radios;
> +            hasInterfaceConflict = lib.intersectLists hostapdInterfaces wirelessInterfaces != [ ];
> +          in
> +          !wirelessEnabled || (wirelessInterfaces != [ ] && !hasInterfaceConflict);
> +        message = "Can't use interface in hostapd, as wpa_supplicant already uses it. Either specify `networking.wireless.interfaces` and exclude those in `services.hostapd.radios` or disable `networking.wireless.enable`";
> +      }
> +      {
> +        assertion = !config.networking.wireless.iwd.enable;

> if you manually run hostapd or wap_supplicant, one coulld also just install the tools in the environment and configure it themselfs manually

Yeah, but good luck writing hostapd configuration manually. There's a reason the NixOS module exists.

> If you have them setup both and they conflict, whould that not end up in a broken system you manually then have to enable disable one or the other service?

If one removes either hostapd or wpa_supplicant (or iwd) unit from the `multi-user.target`, the system is perfectly fine (no races) but the assersion will not allow that.

Configuring a wireless access point and turning it on on-demand is quite common, it's what everyone with a smartphone does, for example. NetworkManager and ConnMann can do this, except their access point is very limited compared to hostapd.
