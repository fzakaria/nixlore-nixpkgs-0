From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 24 Jul 2025 15:59:17 +0000
Message-ID: <427528.rc2228932370@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2228414488@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2228414488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2228932370
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,30 +106,93 @@ let
> [...]
> +          builtins.storeDir
> +          "/etc/"
> +        ] ++ lib.optional (cfg.secretsFile != null) cfg.secretsFile;
> +        DeviceAllow = "/dev/rfkill rw";
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;

My mistake again: I overlooked the explicit `BindPaths = [ … "/dev/rfkill" ]`.
