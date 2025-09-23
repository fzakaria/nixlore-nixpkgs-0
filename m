From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/klipper: Expose firmware and flasher packages in config
Date: Tue, 23 Sep 2025 10:37:15 +0000
Message-ID: <432658.rc2371870398@nixpkgs.nixlore.dev>
In-Reply-To: <432658.patch.f72f1eb0bc38@nixpkgs.nixlore.dev>
References: <432658@nixpkgs.nixlore.dev> <432658.patch.f72f1eb0bc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432658#discussion_r2371870398
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -16,6 +16,68 @@ let
> [...]
> +              klipper = cfg.package;
> +              mcu = lib.strings.sanitizeDerivationName mcu;
> +              firmwareConfig = subcfg.configFile;
> +            }
> +          else
> +            null;
> +
> +        klipperFlashPackage =

idk if that would be useful, but i've exposed `klipper-firmware.makeFlasher { flashDevice }` for the this exact usecase
