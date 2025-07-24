From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 24 Jul 2025 12:43:20 +0000
Message-ID: <427528.rc2228414488@nixpkgs.nixlore.dev>
In-Reply-To: <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2228414488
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

Reading through the systemd man pages I noticed that the `/dev` created with `PrivateDevices` would not contain `/dev/rfkill`. I believe you could create the device node explicitly in `ExecStartPre` or alternatively drop `PrivateDevices` and simply rely on the filtering provided by `DeviceAllow`
