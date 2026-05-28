From: "Soupstraw" <Soupstraw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: missing egl_external_platform.d JSON files
Date: Thu, 28 May 2026 10:25:19 +0000
Message-ID: <525152.c4563094407@nixpkgs.nixlore.dev>
In-Reply-To: <525152@nixpkgs.nixlore.dev>
References: <525152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525152#issuecomment-4563094407
X-GitHub-Login: Soupstraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae Here's what my `nvidia.nix` module looks like right now
```nix
{ config, lib, ... }:
{
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement = {
      enable = false;
      finegrained = false;
    };
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    forceFullCompositionPipeline = true;
  };
  boot.kernelParams = [
    "nvidia-drm.modeset=1"
    "nvidia-drm.fbdev=1"
  ];
  services.xserver.videoDrivers = [ "nvidia" ];
  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = 1;
    # TODO remove once nvidia drivers install egl_external_platform.d automatically
    "__EGL_EXTERNAL_PLATFORM_CONFIG_DIRS" = "$HOME/.config/egl/egl_external_platform.d";
  };
}
```

I also set `hardware.nvidia.open = true` in another module and then I also use the `common-gpu-nvidia-nonprime` module from `nixos-hardware`.
