From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 23 Jul 2025 22:15:30 +0000
Message-ID: <427528.rc2226830176@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2226662053@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2226662053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2226830176
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,30 +106,92 @@ let
> [...]
> +        ProtectProc = "invisible";
> +        ProtectSystem = "strict";
> +        IPAddressDeny = "any";
> +        RemoveIPC = !cfg.userControlled; # wpa_cli requires IPC
> +        RestrictAddressFamilies = [
> +          "AF_UNIX"
> +          "AF_INET"
> +          "AF_INET6"

It seems so:
```
wpa_supplicant[735]: Successfully initialized wpa_supplicant
wpa_supplicant[735]: nl80211: socket(PF_INET,SOCK_DGRAM) failed: Address family not supported by protocol
wpa_supplicant[735]: Failed to initialize driver 'nl80211'
wpa_supplicant[735]: socket(PF_INET,SOCK_DGRAM): Address family not supported by protocol
wpa_supplicant[735]: socket(PF_INET,SOCK_DGRAM): Address family not supported by protocol
wpa_supplicant[735]: wlan0: Failed to initialize driver interface
```
