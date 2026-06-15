From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: fix folder device ID name resolution
Date: Mon, 15 Jun 2026 02:31:48 +0000
Message-ID: <531772.rc3410742845@nixpkgs.nixlore.dev>
In-Reply-To: <531772.patch.458f4ef48eea@nixpkgs.nixlore.dev>
References: <531772@nixpkgs.nixlore.dev> <531772.patch.458f4ef48eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531772#discussion_r3410742845
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -46,6 +46,19 @@ let
> [...]
> +      folder
> +      // {
> +        devices = map (
> +          device:
> +          if builtins.isString device then
> +            { deviceId = cfg.settings.devices.${device}.id; }
> +          else
> +            { deviceId = cfg.settings.devices.${device.name}.id; } // device

handle if device is neither a string nor an attrset by throwing
