From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Tue, 16 Sep 2025 16:24:17 +0000
Message-ID: <440932.rc2353038156@nixpkgs.nixlore.dev>
In-Reply-To: <440932.patch.e3a82366de1d@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev> <440932.patch.e3a82366de1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#discussion_r2353038156
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1325,11 +1325,34 @@ in
> [...]
> +        shouldWarn = wirelessEnabled && (wirelessInterfaces == [ ] || hasInterfaceConflict);
> +      in
> +      if shouldWarn then
> +        [
> +          ''
> +            Don't use interface in hostapd, as wpa_supplicant already uses it.
> +            Either specify `networking.wireless.interfaces` and exclude those in
> +            `services.hostapd.radios` or disable `networking.wireless.enable`

```suggestion
            Some wireless interface is configured for both for client and access point mode:
            this is not allowed. Either specify `networking.wireless.interfaces` and exclude
            those from `services.hostapd.radios` or make sure to not run the `wpa_supplicant`
            and `hostapd` services simultaneously.
```
