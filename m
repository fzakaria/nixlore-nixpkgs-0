From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: do not start at boot when used as NetworkManager backend
Date: Sun, 29 Nov 2026 11:47:05 +0000
Message-ID: <563952.rc4731247674@nixpkgs.nixlore.dev>
In-Reply-To: <563952.patch.d13ebcc2a563@nixpkgs.nixlore.dev>
References: <563952@nixpkgs.nixlore.dev> <563952.patch.d13ebcc2a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563952#discussion_r4731247674
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -7,23 +7,25 @@
> [...]
> -    with config.networking.networkmanager;
> -    optionalAttrs (enable && (wifi.backend == "iwd")) {
> -      # without DefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager
> -      # https://iwd.wiki.kernel.org/interface_lifecycle#interface_management_in_iwd
> -      DriverQuirks.DefaultInterface = "?*";
> -    };
> +  isNetworkManagerBackend =
> +    config.networking.networkmanager.enable && (config.networking.networkmanager.wifi.backend == "iwd");

```suggestion
    config.networking.networkmanager.enable && config.networking.networkmanager.wifi.backend == "iwd";
```
