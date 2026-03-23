From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Mon, 23 Mar 2026 06:50:28 +0000
Message-ID: <499612.rc2973193751@nixpkgs.nixlore.dev>
In-Reply-To: <499612.patch.8a181e033cd1@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev> <499612.patch.8a181e033cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2973193751
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf-desktop.nix b/nixos/tests/stirling-pdf-desktop.nix
> @@ -0,0 +1,121 @@
> [...]
> +          };
> +        };
> +        networking.firewall.allowedTCPPorts = [ port ];
> +      };
> +    client =
> +      { config, pkgs, ... }:
> +      {
> +        virtualisation.memorySize = 4096;

```suggestion
        virtualisation.memorySize = 4096;
        virtualisation.cores = 4;
        virtualisation.qemu.options = [
          # Force qemu at 640x480 resolution
          "-vga none -device virtio-gpu-pci,xres=640,yres=480"
        ];

```

And this should fix the test on your system.
