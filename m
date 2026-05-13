From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 17:35:14 +0000
Message-ID: <519148.rc3236284025@nixpkgs.nixlore.dev>
In-Reply-To: <519148.rc3236078126@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.rc3236078126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3236284025
X-GitHub-Login: nekowinston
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

yeah, not happy with it, I needed it for my VM to work reliably, without having to restart `display-manager` occasionally. I'll look into it some more.
