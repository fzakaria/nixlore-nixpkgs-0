From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Sun, 07 Sep 2025 14:16:28 +0000
Message-ID: <440932.rc2328703499@nixpkgs.nixlore.dev>
In-Reply-To: <440932.patch.e3a82366de1d@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev> <440932.patch.e3a82366de1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#discussion_r2328703499
X-GitHub-Login: oddlama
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

I'm not so sure about the implications of this second assertion. I get that the idea is to prevent iwd from accessing an interface that we use in hostapd but I'm not sure if by doing so we prevent valid usecases that use iwd on a second unrelated interface.

EDIT: After looking at iwd more carefully it looks like it doesn't support excluding any interfaces and always want's to grab all of them, so I think this is fine.
