From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ly: adapt test to new user selection login
Date: Sat, 08 Nov 2025 17:04:18 +0000
Message-ID: <455191.rc2507019157@nixpkgs.nixlore.dev>
In-Reply-To: <455191.patch.15bd3ae26278@nixpkgs.nixlore.dev>
References: <455191@nixpkgs.nixlore.dev> <455191.patch.15bd3ae26278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455191#discussion_r2507019157
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -22,6 +22,13 @@ in
> [...]
>        services.xserver.windowManager.icewm.enable = true;
> +      # FIXME: workaround for aarch64-linux, /dev/dri/card0 race condition
> +      # found the fix from https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1530992582
> +      services.udev.extraRules = ''
> +        ACTION=="add", SUBSYSTEM=="drm", KERNEL=="card0", TAG+="systemd"
> +      '';
> +      systemd.services.display-manager.wants = [ "dev-dri-card0.device" ];
> +      systemd.services.display-manager.after = [ "dev-dri-card0.device" ];

I like this solution, but unfortunately this is not robust enough. Running on an Ampere machine in the cloud:
```
machine # [   59.677254] systemd[1]: Expecting device /dev/dri/card0...
machine # [  359.734247] systemd[1]: dev-dri-card0.device: Job dev-dri-card0.device/start timed out.
machine # [  359.779973] systemd[1]: Timed out waiting for device /dev/dri/card0.
machine # [  359.811426] systemd[1]: dev-dri-card0.device: Job dev-dri-card0.device/start failed with result 'timeout'.
```
