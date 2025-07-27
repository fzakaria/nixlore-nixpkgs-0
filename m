From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Sun, 27 Jul 2025 13:55:34 +0000
Message-ID: <428803.c3124435032@nixpkgs.nixlore.dev>
In-Reply-To: <428803@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803#issuecomment-3124435032
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I'm configuring it correctly. I tried the standard login first but it keeps skipping the login and goes straight to a barebones/default hyprland session.
```
{ pkgs, lib, config, ...}:
{
  services.gnome.gnome-keyring.enable = true;
  programs.seahorse.enable = true; # enable the graphical frontend for managing

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    greetd-password.enableGnomeKeyring = true;
    login.enableGnomeKeyring = true;
  };

  services.displayManager = {
    cosmic-greeter.enable = true;
    autoLogin.enable = false;
    cosmic-greeter.loginSessionCommand = ''
        ${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe' pkgs.cosmic-session "Hyprland  > /dev/null"}
    '';
  };

  # Run XDG autostart, this is needed for a DE-less setup like Hyprland
  services.xserver.desktopManager.runXdgAutostartIfNone = true;
}
```
Also tried:
```
    cosmic-greeter.loginSessionCommand = "Hyprland  > /dev/null";
```
