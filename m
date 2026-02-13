From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Fri, 13 Feb 2026 13:06:45 +0000
Message-ID: <470575.rc2804134041@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3797200608@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3797200608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2804134041
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm/module.nix b/nixos/modules/services/x11/window-managers/dwm/module.nix
> @@ -0,0 +1,612 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    services.xserver = {
> +      enable = true;
> +      windowManager.dwm = {
> +        enable = true;
> +        package = cfg.finalPackage;
> +      };

This is still weird, since now there'd be a separate `windowManager.dwm.enable` defined in [`window-managers/dwm.nix`](https://github.com/NixOS/nixpkgs/tree/fe17e0ab2ef2a3ab5639e91191ddb33d8b68b48c/nixos/modules/services/x11/window-managers/dwm.nix) and a `windowManager.dwm.config.enable` defined here in `window-managers/dwm/`.

This module should replace the `dwm.nix` module, not exist next to it. I'm also not sure this is even getting imported as-is, shouldn't the file name be `default.nix` rather than `module.nix`?
