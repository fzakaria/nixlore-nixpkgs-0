From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.216.01 -> 535.261.03
Date: Tue, 05 Aug 2025 13:05:57 +0000
Message-ID: <428379.c3155138511@nixpkgs.nixlore.dev>
In-Reply-To: <428379@nixpkgs.nixlore.dev>
References: <428379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428379#issuecomment-3155138511
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Linux 6.12 right now, with the following related NixOS options:

```nix
    hardware.graphics = {
      enable = true;
      extraPackages = builtins.attrValues { inherit (pkgs)
        intel-vaapi-driver
        libva-vdpau-driver
        libvdpau-va-gl
        intel-media-driver
        intel-compute-runtime
      ;};
    };
    services.xserver.videoDrivers = [
      "modesetting"
      "nvidia"
    ];
    hardware.nvidia = {
      # https://bbs.archlinux.org/viewtopic.php?pid=2155426#p2155426
      package = config.boot.kernelPackages.nvidiaPackages.legacy_535;
      # Segfaults, see:
      # https://github.com/NixOS/nixpkgs/issues/171361
      nvidiaSettings = false;
      prime = {
        nvidiaBusId = "PCI:2:0:0";
        intelBusId = "PCI:0:2:0";
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      };
    };
```

I opened `nvtop` which showed movement only on the intel GPU side while doing regular stuff like playing with the browser etc. However I have a specific application which uses explicitly the nvidia GPU, which I tested to work as expected with this patch, and also observed that in `nvtop`.
