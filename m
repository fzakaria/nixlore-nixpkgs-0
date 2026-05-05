From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Tue, 05 May 2026 12:38:58 +0000
Message-ID: <507424.c4379280415@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4379280415
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara I played around with your vm.nix, and seemingly got the screenshot portal working (though moving the area with cursor is tricky inside the VM!).
https://github.com/user-attachments/assets/4259cac1-b49f-4f49-abbd-af59a7d1a25b
https://github.com/user-attachments/assets/5dc3b0ae-6ddc-419b-b295-c520849ba67d

vm_mod.nix
```Nix
{ pkgs, lib, ... }:

let
home-manager = builtins.fetchTarball {
  url = "https://github.com/nix-community/home-manager/archive/master.tar.gz";
};
flameshot-custom = pkgs.flameshot; # flameshot 14.0 rc1
in
{
imports = [ "${home-manager}/nixos" ];

virtualisation = {
  memorySize = 4096 * 2;
  cores = 4 * 2;
  diskSize = 8192 * 2;
  graphics = true;
  qemu.options = [
    "-display gtk,gl=on"
  ];
};

networking.hostName = "flameshot-repro-vm";

nixos-shell.mounts = {
  mountHome = false;
  mountNixProfile = false;
  cache = "none"; # default is "loose"
};

services.getty.autologinUser = lib.mkForce "demo";

programs.hyprland = {
  enable = true;
  xwayland.enable = true;
  withUWSM = true;
};

xdg.portal = {
  enable = true;
  wlr.enable = true;
  xdgOpenUsePortal = true;
  extraPortals = with pkgs; [
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk
  ];

  config.hyprland = {
    default = [ "hyprland" "wlr" "gtk" ];
    "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
  };
};

users.users.demo = {
  isNormalUser = true;
  initialPassword = "demo";
  extraGroups = [ "wheel" "video" "input" "audio" ];
};

environment.systemPackages = with pkgs; [
  flameshot-custom
  kitty
];

home-manager.useGlobalPkgs = true;
home-manager.useUserPackages = true;

home-manager.users.demo = { pkgs, ... }: {
  home.stateVersion = "26.05";

  programs.bash = {
    enable = true;
    profileExtra = ''
      if [ "$XDG_VTNR" = "1" ] && uwsm check may-start; then
        exec uwsm start hyprland-uwsm.desktop
      fi
    '';
  };

  home.packages = with pkgs; [ kitty grim slurp wl-clipboard libnotify ];

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;

    settings = {
      bind = [
        "CTRL, Return, exec, kitty"
      ];
    };

    extraConfig = ''
        windowrule = match:class flameshot, no_anim on
        windowrule = match:class flameshot, float on
        windowrule = match:class flameshot, move 0 0
        windowrule = match:class flameshot, pin on
        windowrule = match:class flameshot, no_initial_focus on
        windowrule = match:class flameshot, monitor 1
    '';
  };

  programs.waybar = {
    enable = true;
    systemd.enable = true;
    settings.mainBar = {
      modules-left = [ "hyprland/workspaces" ];
      modules-center = [ "clock" ];
      modules-right = [ "cpu" "memory" "tray" ];
    };
  };

  xdg.portal.enable = lib.mkForce false;

  services.mako = {
    enable = true;
    width = 500;
    height = 200;
  };

  services.flameshot = {
    enable = true;
    package = flameshot-custom;
    settings.General = {
      disabledTrayIcon = false;
      showStartupLaunchMessage = true;
    };
  };
};

system.stateVersion = "26.05";
}
```
Could you please also try this config and see if you can replicate the results? The changes I made are disabling xdg portal config through Home Manager and explicitly setting a portal conf for Hyprland, otherwise should not have differences.

EDIT: removed leftover `glib` that I used for debugging.
