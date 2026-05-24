From: "nikamarisa" <nikamarisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Sun, 24 May 2026 10:45:18 +0000
Message-ID: <523332.c4528189167@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4528189167
X-GitHub-Login: nikamarisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine with gnome. Here GDM can't find the gnome-session binary, which is needed since the login screen is a gnome session in kiosk mode.
The NixOS Gnome module adds the gnome-session  package to `environment.systemPackages`, which means GDM can find it.
Once that's solved, the next issue is that it can't find `${pkgs.gdm}/gnome-session/sessions/gnome-login.session`, which is the greeter's kiosk session. This isn't an issue with Gnome either, since the NixOS module sets `environment.pathsToLink = ["/share"]`. In this case a more narrow approach of just `environment.pathsToLink = ["/share/gnome-sessions"]` or `environment.sessionVariables.XDG_DATA_DIRS = ["${pkgs.gdm}/share"]` should work just as well.

The following minimal config can successfully start GDM and allows to login, however once niri starts the display freezes with the previous content, i.e the login screen. But according to systemd, niri is started sucessfully, so i don;t think this is an GDM issue.
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.gdm-without-gnome = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({
          pkgs,
          lib,
          ...
        }: {
          programs.niri.enable = true;

          services.displayManager.gdm.enable = true;

          users.users.test = {
            isNormalUser = true;
            password = "test";
            extraGroups = ["wheel"];
          };

          environment.sessionVariables.XDG_DATA_DIRS = ["${pkgs.gdm}/share"]; 
          # or alternatively: environment.pathsToLink = ["/share/gnome-sessions"];

          services.displayManager.gdm.settings.debug.Enable = true;
        
          environment.systemPackages = [pkgs.gnome-session];
        })
      ];
    };
    packages.x86_64-linux.default = self.nixosConfigurations.gdm-without-gnome.config.system.build.vm;
    apps.x86_64-linux.default = {
      type = "app";
      program = "${self.packages.x86_64-linux.default}/bin/run-nixos-vm";
    };
  };
}
```
