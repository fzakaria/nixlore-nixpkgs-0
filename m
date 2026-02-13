From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rog-control-center: no tray icon
Date: Fri, 13 Feb 2026 11:06:38 +0000
Message-ID: <455932.c3896589040@nixpkgs.nixlore.dev>
In-Reply-To: <455932@nixpkgs.nixlore.dev>
References: <455932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455932#issuecomment-3896589040
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to fix this by adding these parameters to my shell/panel, which provides tray functionality:
```nix
    systemd.user.services.dms = {
      Service.ExecStartPost = "${pkgs.coreutils}/bin/sleep 5";
      Unit.Before = [
        "xdg-desktop-autostart.target"
      ];
    };
```
The panel should start before autostart target and in this case, sleep is required in post start, as this app won't provide ready status to systemd.

From what I see, autostart is working as intended.
