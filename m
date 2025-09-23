From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia: System no longer boots after update, missing kernel modules
Date: Tue, 23 Sep 2025 03:06:12 +0000
Message-ID: <445092.c3322205396@nixpkgs.nixlore.dev>
In-Reply-To: <445092@nixpkgs.nixlore.dev>
References: <445092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445092#issuecomment-3322205396
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a minimal config of the nvidia options I'm using

```


{
  config,
  lib,
  pkgs,
  ...
}:
let
  enableCuda =
    packages:
    (
      final: prev:
      builtins.listToAttrs (
        map (pkgName: {
          name = pkgName;
          value = prev.${pkgName}.override {
            cudaSupport = true;
          };
        }) packages
      )
    );
in
{
  # Enable proper Nvidia support for various packages
  nixpkgs.overlays = lib.singleton (enableCuda [
    "btop"
    "wivrn"
    "digikam"
    "obs-studio"
    "sunshine"
  ]);

  # Enable proper Nvidia support for various packages
  #nixpkgs.config.cudaSupport = lib.mkForce true;

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    open = false;
    nvidiaSettings = false;
    package = config.boot.kernelPackages.nvidiaPackages.beta;
  };

  programs.nix-ld.libraries = [
    config.hardware.nvidia.package
  ]
  ++ (with pkgs; [
    nvidia-vaapi-driver
  ]);

  environment = {
    systemPackages = with pkgs; [ nvtopPackages.full ];
    sessionVariables = {
      # Necessary to make Minecraft Wayland GLFW work with Wayland+Nvidia
      __GL_THREADED_OPTIMIZATIONS = "0";
      #PROTON_ENABLE_NVAPI = 1;
      #DXVK_ENABLE_NVAPI = 1;
    };
  };
}

boot.kernelPackages = pkgs.linuxPackages_latest;

  services.displayManager.sddm = {
    enable = true;
    autoNumlock = true;
    enableHidpi = true;
    wayland.enable = true;
  };

  # Enable Desktop Environment
  services.desktopManager.plasma6 = {
    enable = true;
    enableQt5Integration = true;
  };
```

Along with my [disko config](https://github.com/NovaViper/NixConfig/blob/59eb42bf317c8cc8fed3e6adb9b72f9003e416aa/hosts/ryzennova/config/disko.nix) and [hardware-configuration](https://github.com/NovaViper/NixConfig/blob/fe2800388f82f199f348af8d094d18ac3d9900a7/hosts/ryzennova/hardware-configuration.nix#L22)
