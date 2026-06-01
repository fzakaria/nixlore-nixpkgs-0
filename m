From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 01 Jun 2026 13:14:52 +0000
Message-ID: <523332.c4592921712@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4592921712
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: you can remove the need for `environment.sessionVariables.XDG_DATA_DIRS` to be set by simply doing:

```nix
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
        XDG_DATA_DIRS           DEFAULT="''${XDG_DATA_DIRS}:${env.XDG_DATA_DIRS}:${pkgs.gdm}/share"
        GDM_X_SERVER_EXTRA_ARGS DEFAULT="${env.GDM_X_SERVER_EXTRA_ARGS}"
      '';
    readenv = 0;
  };
};
```

@nekowinston does this make sense to integrate into your PR? feels reasonable to have `gdm`'s `share` folder in the `XDG_DATA_DIRS` and it fixes the issues without having to pollute `environment.sessionVariables`.
