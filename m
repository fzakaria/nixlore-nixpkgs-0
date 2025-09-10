From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Wed, 10 Sep 2025 17:55:40 +0000
Message-ID: <440932.rc2337510497@nixpkgs.nixlore.dev>
In-Reply-To: <440932.rc2328703499@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev> <440932.rc2328703499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#discussion_r2337510497
X-GitHub-Login: 6543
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

if you manually run hostapd or wap_supplicant, one coulld also just install the tools in the environment and configure it themselfs manually ?

If you have them setup both and they conflict, whould that not end up in a broken system you manually then have to enable disable one or the other service?

I think this is nothing nixos should encourage ... you either have a own toggle and just rebuild-switch in your config

I dont know of another edgecase witch we should encourage to even support?

@rnhmjoj correct me if i am wrong or miss something :)
