From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Sun, 07 Sep 2025 14:38:43 +0000
Message-ID: <440932.rc2328711707@nixpkgs.nixlore.dev>
In-Reply-To: <440932.rc2328705179@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev> <440932.rc2328705179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#discussion_r2328711707
X-GitHub-Login: 6543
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

sure, i just found out by accident - so it might be a good idea to explizite document it again
