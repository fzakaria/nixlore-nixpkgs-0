From: "remdrivet" <remdrivet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onetbb
Date: Sun, 19 Oct 2025 20:06:40 +0000
Message-ID: <453597.c3419920126@nixpkgs.nixlore.dev>
In-Reply-To: <453597@nixpkgs.nixlore.dev>
References: <453597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453597#issuecomment-3419920126
X-GitHub-Login: remdrivet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my configuration.nix edited for a little privacy...

{ config, lib, pkgs, ... }:

let
  zfsCompatibleKernelPackages = lib.filterAttrs (
    name: kernelPackages:
    (builtins.match "linux_[0-9]+_[0-9]+" name) != null
    && (builtins.tryEval kernelPackages).success
    && (!kernelPackages.${config.boot.zfs.package.kernelModuleAttribute}.meta.broken)
  ) pkgs.linuxKernel.packages;
  latestKernelPackage = lib.last (
    lib.sort (a: b: (lib.versionOlder a.kernel.version b.kernel.version)) (
      builtins.attrValues zfsCompatibleKernelPackages
    )
  );
  nixvim = import (builtins.fetchGit {
    url = "https://github.com/nix-community/nixvim";
    ##### If you are not running an unstable channel of nixpkgs, select the corresponding branch of Nixvim.
    ##### ref = "nixos-25.05";
  });
in

{
  imports =
    [
      nixvim.nixosModules.nixvim
      <nixos-hardware/lenovo/thinkpad/p53>
      ./hardware-configuration.nix
    ];

  ##### BOOT Stuff
  boot.loader.systemd-boot.enable = true;
  boot.kernelPackages = latestKernelPackage;
  boot.loader.efi.canTouchEfiVariables = true;
  powerManagement.enable = true;

  ##### BUETOOTH
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
  hardware.bluetooth.settings = {
	General = {
		Experimental = true;
	};
  };

  ##### LANGUAGE Stuff
  i18n.defaultLocale = "en_GB.UTF-8";

  ##### GRAPHICS
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };
  hardware.nvidia.open = false;
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.production;
  hardware.nvidia.prime = {
    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:1:0:0";
    sync.enable = true;
  };
  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];

  ##### SOUND Stuff
  security.rtkit.enable = true;
  services.avahi.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    raopOpenFirewall = true;
    extraConfig = {
      pipewire."99-silent-bell.conf" = { "Context.properties" = { "module.x11.bell" = false; }; };
      pipewire."10-airplay" = { "context.modules" = [ { name = "libpipewire-module-raop-discover"; } ]; };
    };
  };
  services.mpd = {
   enable = true;
   user = "user";
   musicDirectory = "/music" ;
   extraConfig = ''
    audio_output {
      type "pipewire"
      name "Pipewire"
    }
   '';
  };
  systemd.services.mpd.environment = {
    XDG_RUNTIME_DIR = "/run/user/1000";
  };

  ##### USER Account, set passwd!
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };
  services.getty.autologinUser = "user";

  ##### APPS n' PACKAGES
  nixpkgs.config.allowUnfree = true;
  programs.fish = { enable = true; interactiveShellInit = '' set fish_greeting # Disable greeting ''; };
  programs.hyprland = { enable = true; withUWSM = true; xwayland.enable = true; };
  programs.niri.enable = true;
  programs.foot = { enable = true; enableFishIntegration = true; };
  programs.obs-studio = { enable = true; package = ( pkgs.obs-studio.override { cudaSupport = true; } ); plugins = with pkgs.obs-studio-plugins; [ wlrobs obs-backgroundremoval obs-pipewire-audio-capture obs-gstreamer obs-vkcapture ]; };
  programs.steam = { enable = true; remotePlay.openFirewall = true; dedicatedServer.openFirewall = true; };
  programs.nixvim = { enable = true; defaultEditor = true; viAlias = true; vimAlias = true; };

  ##### List packages installed in system profile.
  environment.systemPackages = with pkgs; [
    brightnessctl
    btop
    davinci-resolve-studio
    dbeaver-bin
    discord-ptb
    fishPlugins.done
    fishPlugins.fzf-fish
    fishPlugins.forgit
    fishPlugins.hydro
    fishPlugins.grc
    fishPlugins.z
    fuzzel
    fzf
    gimp3
    git
    grc
    keepassxc
    libreoffice-qt
    librewolf
    mako
    ncmpcpp
    neomutt
    nvtopPackages.nvidia
    pfetch
    samba
    swaybg
    thunderbird
    transmission_4-gtk
    vlc
    waybar
    weechat
    wget
    xwayland-satellite
  ];

  ##### FONTS
  fonts.packages = with pkgs; [
    font-awesome
    nerd-fonts.victor-mono
    nerd-fonts.monofur
    nerd-fonts.martian-mono
    nerd-fonts.iosevka-term
    nerd-fonts.hack
    nerd-fonts.go-mono
    nerd-fonts.recursive-mono
    victor-mono
    uiua386
  ];

  ##### SERVICES
  services.zfs.autoScrub.enable = true;
  services.libinput.enable = true;
  services.zfs.trim.enable = true;
  services.thermald.enable = true;
  services.tlp.enable = true;
  services.gvfs.enable = true;
  services.udev.enable = true;
  services.udev.extraRules = ''
    SUBSYSTEMS=="usb", SUBSYSTEM=="block", ACTION=="add", ENV{ID_FS_USAGE}=="filesystem", RUN+="${pkgs.writeShellScript "udev-mount.sh" ''
        ${pkgs.systemd}/bin/systemd-mount --no-block --automount=yes --collect --options=X-mount.mkdir "$DEVNAME" "/run/media/$ID_FS_LABEL"
    ''}"
    SUBSYSTEMS=="usb", SUBSYSTEM=="block", ACTION=="remove", ENV{ID_FS_USAGE}=="filesystem", RUN+="${pkgs.writeShellScript "udev-unmount.sh" ''
        ${pkgs.systemd}/bin/systemd-umount "$DEVNAME" "/run/media/$ID_FS_LABEL"
        ${pkgs.coreutils}/bin/rmdir "/run/media/$ID_FS_LABEL"
    ''}"
'';

  ##### FIREWALL & SECURITY
  security.doas.enable = true;
  security.sudo.enable = false;
  security.doas.extraRules = [{
    users = ["user"];
    keepEnv = true;
    persist = true;
  }];

  ##### NIX SETTINGS
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
#####  nix.settings.auto-optimise-store = true;
#####  nix.gc = {
#####    automatic = true;
#####    dates = "weekly";
#####    options = "--delete-older-than 15d";
#####  };
#####  system.autoUpgrade = {
#####    enable = true;
#####    dates = "02:00";
#####    randomizedDelaySec = "45min";
#####    allowReboot = false;
#####    flags = [ "--print-build-logs" ];
#####  };

  ##### BACKUP Config to (/run/current-system/configuration.nix)
  system.copySystemConfiguration = true;

  ##### Do NOT change this value
  system.stateVersion = "25.05";
}
