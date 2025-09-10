From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: wrong scaling on KDE Plasma when NIXOS_OZONE_WL is set
Date: Wed, 10 Sep 2025 11:10:21 +0000
Message-ID: <440567.c3274474767@nixpkgs.nixlore.dev>
In-Reply-To: <440567@nixpkgs.nixlore.dev>
References: <440567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440567#issuecomment-3274474767
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still reproduce the issue on v3.4.12 (and you are mistaken, [it does not use the latest electron](https://github.com/laurent22/joplin/blob/v3.4.12/packages/app-desktop/package.json#L163)). I can however confirm that using electron_35 fixes it.

  Steps I used to reproduce it:
```nix
# configurations.nix
{ pkgs, ... }:
{
  virtualisation.vmVariant.virtualisation = {
    memorySize = 4096;
    cores = 4;
  };         

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.vm = {
    isNormalUser = true;
    initialPassword = "test";
  };

  services.desktopManager.plasma6.enable = true;

  services.displayManager = {
    defaultSession = "plasma";
    sddm = {
      enable = true;
      wayland.enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
    joplin-desktop
  ];

  environment.variables.NIXOS_OZONE_WL = 1;

  system.stateVersion = "25.05";
}
```
```sh
nixos-rebuild build-vm -I nixos-config=./configuration.nix -I nix_path='<nixpkgs/nixos>' -I nixpkgs=/home/fugi/git/nixpkgs/.worktree/pr-441675 --no-flake
result/bin/run-nixos-vm
```
-> set display scale to 125%
-> run in Konsole `joplin-desktop --open-dev-tools`
-> in devtools console run `window.devicePixelRatio`
