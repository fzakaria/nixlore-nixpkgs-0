From: "mbtns" <mbtns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud: fails to start on NixOS 26.05 with missing EGL libraries
Date: Sat, 06 Jun 2026 22:24:43 +0000
Message-ID: <528746.c4640627837@nixpkgs.nixlore.dev>
In-Reply-To: <528746@nixpkgs.nixlore.dev>
References: <528746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528746#issuecomment-4640627837
X-GitHub-Login: mbtns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion, I updated my systemd service as such: 
```
systemd.user.services.pcloud = {
    description = "Start pCloud on GNOME login";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    enable = true;
    serviceConfig = {
      Type = "simple";
      ExecStartPre = "/run/current-system/sw/bin/sleep 10";
      ExecStart = "/etc/profiles/per-user/${mainUser}/bin/pcloud";
      Restart = "on-failure";
      RestartSec = 5;
      StandardOutput = "journal";
      StandardError = "journal";
    };
  };
```

And disabled the autostart from pCloud via the GUI (which removes the .desktop file in Gnome's autostart folder. 

It starts up OK, but fails to mount the drive. 
```
-- Boot 86ec079df84345b5a67de9102ec6caef --
Apr 22 11:25:07 hue-gnome systemd[4322]: Started Start pCloud on GNOME login.
Apr 22 11:25:07 hue-gnome pcloud[6191]: pCloud Drive is not mounted
Apr 22 11:25:08 hue-gnome pcloud[6191]: Down: Everything Downloaded| Up: Everything Uploaded, status is SCANNING
Apr 22 11:25:08 hue-gnome pcloud[6191]: STATUS -------------> 13
Apr 22 11:25:08 hue-gnome pcloud[6262]: sh: line 1: which: command not found
```

So something appears to be missing/broken when launching via the systemd service vs via the terminal or the GNOME autostart or just clicking the desktop icon. Of course this might no longer be an issue if the autostart entry no longer breaks when the store path changes (e.g. mullvad VPN appears to be fine this way). So will disable the systemd service for now.
