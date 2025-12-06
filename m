From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad-wayland: FreeCAD starts, but no 3D rendering (e.g. the part view remains blank white)
Date: Sat, 06 Dec 2025 19:29:40 +0000
Message-ID: <468456.c3621006031@nixpkgs.nixlore.dev>
In-Reply-To: <468456@nixpkgs.nixlore.dev>
References: <468456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468456#issuecomment-3621006031
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce on another device with an AMD GPU, so it seems to be ~~novideo~~ nvidia related. Unfortunately my config is not publicly available, but the relevant excerpt likely is this:

```nix
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    open = false;
    nvidiaSettings = true;
  };

  boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_17;
```
