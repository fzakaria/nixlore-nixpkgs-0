From: "Zragnyyl" <Zragnyyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gparted fails to open
Date: Mon, 26 Oct 2026 23:14:22 +0000
Message-ID: <578944.c6429558907@nixpkgs.nixlore.dev>
In-Reply-To: <578944@nixpkgs.nixlore.dev>
References: <578944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578944#issuecomment-6429558907
X-GitHub-Login: Zragnyyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6\. Using nixos-26.05 with KDE Plasma 6 and gparted (opened from the start menu) things worked properly for me.
>         Could you show your conifg or at least the parts where you declared KDE?

{ config, lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  programs.steam.enable = true;

  services.flatpak.enable = true;

  imports = [
    ./hardware-configuration.nix
    <nixos-hardware/asus/zephyrus/ga401>
  ];

  # GRUB on UEFI
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    useOSProber = true;
  };

  boot.kernelParams = [ "video=eDP-1:1920x1080@100" ];

  boot.plymouth.enable = true;

  boot.loader.efi.canTouchEfiVariables = true;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Firmware
  hardware.enableRedistributableFirmware = true;

  # NVIDIA RTX 3060
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia.open = true;
  hardware.nvidia.modesetting.enable = true;

  # KDE Plasma 6
  services = {
    desktopManager.plasma6.enable = true;

    displayManager.sddm = {
       enable = true;
       wayland.enable = true;
     };
   };

  # Touchpad
  services.libinput.enable = true;

  # Audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  security.rtkit.enable = true;
  services.pulseaudio.enable = false;

  # User
  users.users.zrag = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };

  # Locale/time
  time.timeZone = "America/Mexico_City";

  # Nix
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Basic programs
  environment.systemPackages = with pkgs; [
    firefox
    git
    wget
    curl
    gparted
    fastfetch
    jq
    python3
    unzip
    parabolic
    plasmusic-toolbar
    prismlauncher
  ];

  system.stateVersion = "26.05";
}

here
