From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librepods: Crashes when opening the QT panel
Date: Tue, 24 Nov 2026 23:09:21 +0000
Message-ID: <592302.c7147076807@nixpkgs.nixlore.dev>
In-Reply-To: <592302@nixpkgs.nixlore.dev>
References: <592302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592302#issuecomment-7147076807
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this issue persists even with the `_testing` kernel.

Here is my librepods config, it may help:

```nix
{...}: {
  flake.nixosModules.services_librepods = {
    pkgs,
    lib,
    ...
  }: {
    programs.librepods.enable = true;

    # https://github.com/librepods-org/librepods#vendorid-spoofing
    hardware.bluetooth.settings.General.DeviceID = "bluetooth:004C:0000:0000";

    # Sudoless access to librepods
    users.users.dastarruer.extraGroups = [
      "librepods"
    ];

    systemd.user.services.librepods = {
      description = "Auto-start librepods";
      wantedBy = ["graphical-session.target"];
      partOf = ["graphical-session.target"];
      after = ["graphical-session.target"];
      serviceConfig = {
        ExecStart = lib.getExe pkgs.librepods;
        # Qt 6.5+ dlopens libxcb-cursor for the xcb plugin
        Environment = [
          "LD_LIBRARY_PATH=${lib.makeLibraryPath [pkgs.xcb-util-cursor]}"
        ];
        Restart = "on-failure";
        RestartSec = 3;
      };
      unitConfig = {
        StartLimitIntervalSec = 60;
        StartLimitBurst = 5;
      };
    };
  };
}
```

There might be some config option I'm missing that is causing this issue. I have `qt.enable` set to `true`, so idk what that could be.
