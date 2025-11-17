From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 17 Nov 2025 14:46:22 +0000
Message-ID: <459790.rc2534378145@nixpkgs.nixlore.dev>
In-Reply-To: <459790.rc2534304111@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev> <459790.rc2534304111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#discussion_r2534378145
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -67,327 +126,442 @@ in
> [...]
> +          assertion = config.networking.networkmanager.enable;
> +          message = "Plasma Mobile requires NetworkManager.";
> +        }
> +        {
> +          # The user interface breaks without bluetooth
> +          assertion = config.hardware.bluetooth.enable;
> +          message = "Plasma Mobile requires Bluetooth.";
> +        }

I took it from the plasma 5 definition, but fair enough - removed these 2 asserts.
