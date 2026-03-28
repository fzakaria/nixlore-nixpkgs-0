From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Sat, 28 Mar 2026 20:25:47 +0000
Message-ID: <499612.rc3005280144@nixpkgs.nixlore.dev>
In-Reply-To: <499612.patch.8a181e033cd1@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev> <499612.patch.8a181e033cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r3005280144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf-desktop.nix b/nixos/tests/stirling-pdf-desktop.nix
> @@ -0,0 +1,131 @@
> [...]
> +          qemu.options = [
> +            # Force qemu at 640x480 resolution
> +            "-vga none -device virtio-gpu-pci,xres=640,yres=480"
> +          ];
> +        };
> +        imports = [ ./common/wayland-cage.nix ];
> +        services.cage.program = lib.getExe pkgs.stirling-pdf-desktop;
> +        systemd.tmpfiles.settings."stirling-provisioning.json"."/etc/stirling-pdf/stirling-provisioning.json"."L+".argument =

I wonder if we should create an option for that
