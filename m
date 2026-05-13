From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 16:59:05 +0000
Message-ID: <519148.rc3236078126@nixpkgs.nixlore.dev>
In-Reply-To: <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3236078126
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -248,25 +206,16 @@ in
> [...]
>          execCmd = "exec ${gdm}/bin/gdm";
> -        preStart = lib.optionalString (defaultSessionName != null) ''
> -          # Set default session in session chooser to a specified values – basically ignore session history.
> -          ${setSessionScript}/bin/set-session ${config.services.displayManager.sessionData.autologinSession}
> -        '';
> +        preStart =
> +          # sleep to avoid a race condition where userdb allocation isn't available yet, and gdm fails to start
> +          "sleep 1"

This is no good. We have to fix the race condition here rather than hacking around it like this. This looks to me like the systemd dependency ordering isn’t quite right.

What does the upstream `gdm.service` do here? There’s a desire to move away from our weird `services.displayManager.generic` infrastructure to using upstream units, with overrides if necessary; maybe this would be a good opportunity to do that if it doesn’t have this problem. See https://github.com/NixOS/nixpkgs/blob/13c1852f63a76fd3a651ba2d5cf038d6671a04c0/nixos/modules/services/display-managers/plasma-login-manager.nix for an example.
