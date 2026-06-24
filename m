From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wivrn: Fix application starter
Date: Wed, 24 Jun 2026 22:46:07 +0000
Message-ID: <534786.rc3470749940@nixpkgs.nixlore.dev>
In-Reply-To: <534786.rc3470217146@nixpkgs.nixlore.dev>
References: <534786@nixpkgs.nixlore.dev> <534786.rc3470217146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534786#discussion_r3470749940
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -184,6 +196,11 @@ in
>              IPC_EXIT_ON_DISCONNECT = "off";
>              PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES = mkIf cfg.steam.importOXRRuntimes "1";
>            } cfg.monadoEnvironment;
> +          # WiVRn scans for .desktop files in $XDG_DATA_DIRS for the application launcher,
> +          # which will execute the command in Exec when selected in the headset. If the
> +          # Exec path isn't absolute, it will be resolved relative to $PATH, so we must
> +          # not override the value of $PATH.
> +          enableDefaultPath = false;

enableDefaultPath is true by default, which adds [a few basic packages to `path`](https://github.com/NixOS/nixpkgs/blob/798607c40ec96f858ec3c976f689b588c299f3ae/nixos/lib/systemd-lib.nix#L713), breaking the application launcher as if `path` is not empty it [completely replaces the value of `$PATH`](https://github.com/NixOS/nixpkgs/blob/798607c40ec96f858ec3c976f689b588c299f3ae/nixos/lib/systemd-lib.nix#L660). You can see this by evaluating `nixosConfigurations.<hostname>.config.systemd.user.services.wivrn.environment` without this PR applied, or inspecting the environ of the running wivrn-server process with `sudo cat /proc/$(pidof wivrn-server)/environ | tr '\0' '\n' | less`
