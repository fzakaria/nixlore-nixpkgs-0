From: "nikamarisa" <nikamarisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 25 May 2026 05:20:54 +0000
Message-ID: <523332.c4531736560@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4531736560
X-GitHub-Login: nikamarisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding `pkgs.gnome-session` to `environment.systemPath` it's possible to use `pam_env.so` in `security.pam.services.gdm-launch-environment.rules.session` to add `${pkgs.gnome-session}/bin` .

As a quick and dirty hack so i don't have do edit the module:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.gdm-without-gnome = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({
          config,
          pkgs,
          lib,
          ...
        }: {
          programs.niri.enable = true;
          services.displayManager.gdm.enable = true;
          programs.sway.enable = true; # thx to @nekowinston

          users.users.test = {
            isNormalUser = true;
            password = "test";
            extraGroups = ["wheel"];
          };

          environment.sessionVariables.XDG_DATA_DIRS = ["${pkgs.gdm}/share"];

          services.displayManager.gdm.settings.debug.Enable = true;

          # add pkgs.gnome-session to the greeter's PATH
          security.pam.services.gdm-launch-environment.rules.session.gnome-session-path = {
            inherit (config.security.pam.services.gdm-launch-environment.rules.session.env) control modulePath;
            order = config.security.pam.services.gdm-launch-environment.rules.session.env.order + 50;
            settings = {
              conffile = let
                envfile = pkgs.writeText "gnome-session-path.env" ''
                  PATH   DEFAULT="''${PATH}:${pkgs.gnome-session}/bin"
                '';
                in "${envfile}";
              readenv = 0;
            };
          };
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

i briefly thought about setting `default-path` in GDM's mesonFlags ot add gnome-session, but a) gnome session depends on gnome-shell, which in turn depends on GDM, which leads to infinite recursion, and b) the default PATH is just that, a default that's used if PATH is unset. Since we set a PATH via PAM, the `default-path` option will never have an effect anyway.

EDIT: now that i think about it, the gdm-launch-environment pam rules are probably also a better place to add `${pkgs.gdm}/share` to the greeter's `XDG_DATA_DIRS` instead of adding it to `environment.sessionVariables.XDG_DATADIRS`.

EDIT 2: on a fresh VM, if `services.displayManager.defaultSession` is not set (the default) and if you don't select a session on the login screen, GDM will try to launch a Gnome session for you, which it naturally can't find. This immediately logs you out and drops you to the login screen.
