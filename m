From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katana-usb-audio: init at unstable-2026-03-20; nixos/katana-usb-audio: init
Date: Mon, 23 Mar 2026 20:25:37 +0000
Message-ID: <501771.rc2977405816@nixpkgs.nixlore.dev>
In-Reply-To: <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev> <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771#discussion_r2977405816
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/katana-usb-audio/default.nix b/pkgs/os-specific/linux/katana-usb-audio/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  makeFlags = [
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "MODULE_DIR=$(out)/lib/modules/${kernel.modDirVersion}/extras"
> +    "UDEV_RULES_DIR=$(out)/etc/udev/rules.d"
> +  ];
> +
> +  patches = [ ./makefile.patch ];

It might be easier to manually install those two files in a custom `installPhase` instead of patching the makefile.
