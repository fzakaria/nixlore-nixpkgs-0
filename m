From: "Thfvdb" <Thfvdb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_340: Add latest AUR patches
Date: Thu, 14 Aug 2025 20:07:01 +0000
Message-ID: <431576.c3189734082@nixpkgs.nixlore.dev>
In-Reply-To: <431576@nixpkgs.nixlore.dev>
References: <431576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431576#issuecomment-3189734082
X-GitHub-Login: Thfvdb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to this change, I had some issues with using the `legacy_340` package on NixOS. I don't think the package works as is. These issues are not solved with these changes, but are not caused by them either.
1. The AUR repo contains a file, `20-nvidia.conf`, with some configuration for xorg. Most of this configuration is optional, but it contains a serverFlag that is required for X to start at all. Locally I set this with `services.xserver.serverFlagsSection = ''
    Option "IgnoreABI" "1"
  '';
`, but I was wondering if this could somehow be solved automatically when setting `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_340;`
2. Applications using OpenGL cause segfaults. I suspect this is because xorg loads its own implementation of `libglx` instead of a compatible one from Nvidia. At least that's a warning that's issued in X.0.log. I tried loading the `libglx.so.340.108` that's in /lib/xorg/modules/extensions in this package, but then I'm missing a lot of shared object files. These files are built in `
pkgs/os-specific/linux/nvidia-x11/builder.sh`, but not copied into the package. I managed to get them in there by changing the script locally, but then need to let the system know where to find them, so my idea is to change the script to get the .so files symlinked somehow. I would like to have someone weigh in on this though. Maybe there's a much easier way to do this.
