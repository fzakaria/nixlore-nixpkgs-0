From: "danimalquackers" <danimalquackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Mon, 01 Jun 2026 22:36:00 +0000
Message-ID: <523948.c4597049928@nixpkgs.nixlore.dev>
In-Reply-To: <523948@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#issuecomment-4597049928
X-GitHub-Login: danimalquackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I posted the thread linked in https://github.com/NixOS/nixpkgs/pull/523948#issuecomment-4590594220, and they suggested I post here. I'm not entirely convinced it's the same issue, but it does have some resemblance and may have a similar underlying cause. Unfortunately, my attempt to implement the fix does not seem to change anything:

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
          PATH              DEFAULT="''${PATH}:${pkgs.gnome-session}/bin"
      XDG_DATA_DIRS                 DEFAULT="''${XDG_DATA_DIRS}:${env.XDG_DATA_DIRS}"
      GDM_X_SERVER_EXTRA_ARGS   DEFAULT="${env.GDM_X_SERVER_EXTRA_ARGS}"
    '';
      readenv = 0;
    };
  };
```

Here are the logs of several attempts to log in with my fingerprint (I've also tried password with the same result): [logs.txt](https://github.com/user-attachments/files/28483554/logs.txt)
