From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:32:29 +0000
Message-ID: <502210.rc2973334948@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.6243e4777e75@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.6243e4777e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973334948
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix b/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix
> @@ -0,0 +1,137 @@
> [...]
> +      {
> +        virtualisation.cores = 4;
> +        virtualisation.memorySize = 4096;
> +        virtualisation.qemu.options = [
> +          # Force qemu at 640x480 resolution
> +          "-vga none -device virtio-gpu-pci,xres=640,yres=480"
> +        ];
> +        imports = [ (hostPkgs.path + "/nixos/tests/common/wayland-cage.nix") ];

Here I found this approach to import the module.

What do people feel about having nixos tests tied to a package's directory? Now that modular services live there as well. (I like it)
