From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ly: adapt test to new user selection login
Date: Sun, 09 Nov 2025 02:18:11 +0000
Message-ID: <455191.rc2507470364@nixpkgs.nixlore.dev>
In-Reply-To: <455191.rc2507019157@nixpkgs.nixlore.dev>
References: <455191@nixpkgs.nixlore.dev> <455191.rc2507019157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455191#discussion_r2507470364
X-GitHub-Login: phanirithvij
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

It seems to be an unresolved bug that's been reported quite a while ago. https://github.com/systemd/systemd/issues/25408

Maybe there are many other nixosTests running xorg that face this issue.

I hit it only once out of a hundred on x86_64, when I ran the ly test in a loop. But it consistently happens on aarch64.
