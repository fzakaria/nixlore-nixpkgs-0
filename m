From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rog-control-center: no tray icon
Date: Mon, 02 Feb 2026 18:50:42 +0000
Message-ID: <455932.c3837030713@nixpkgs.nixlore.dev>
In-Reply-To: <455932@nixpkgs.nixlore.dev>
References: <455932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455932#issuecomment-3837030713
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary fix, I've created this systemd user service:
```nix
    systemd.user.services.rog-control-center = {
      description = "rog-control-center";
      after = [ cfg.target ];
      partOf = [ cfg.target ];
      startLimitBurst = 5;
      startLimitIntervalSec = 120;
      wantedBy = [ cfg.target ];

      serviceConfig = {
        Type = "simple";
        ExecStart = lib.getExe' pkgs.asusctl "rog-control-center";
        Restart = "always";
        RestartSec = 1;
        TimeoutStopSec = 10;
        ExecStartPre = "${pkgs.coreutils}/bin/sleep 5";
      };
    };
```
For `cfg.target`, I've set `dms.service` (dank-material-shell service), which must be loaded beforehand to provide tray functionality.
