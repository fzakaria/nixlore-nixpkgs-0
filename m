From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 01 Jun 2026 10:42:36 +0000
Message-ID: <523332.c4591820182@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4591820182
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use @nekowinston's PR as a standlone bit of configuration, the following snippet should be all that is needed.

```nix
services.displayManager.gdm.enable = true;

security.pam.services.gdm-launch-environment.rules.session.gnome-session-path = {
  order = config.security.pam.services.gdm-launch-environment.rules.session.systemd.order + 50;
  control = "required";
  modulePath = "${config.security.pam.package}/lib/security/pam_env.so";

  settings = {
    conffile =
      let
        env = config.services.displayManager.generic.environment;
      in
      pkgs.writeText "gdm-launch-environment-env-conf" ''
        PATH                    DEFAULT="''${PATH}:${pkgs.gnome-session}/bin"
        XDG_DATA_DIRS           DEFAULT="''${XDG_DATA_DIRS}:${env.XDG_DATA_DIRS}"
        GDM_X_SERVER_EXTRA_ARGS DEFAULT="${env.GDM_X_SERVER_EXTRA_ARGS}"
      '';
    readenv = 0;
  };
};
```

This should give PAM configuration more-or-less identical to that in #523948.
