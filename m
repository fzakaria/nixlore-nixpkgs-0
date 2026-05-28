From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: race condition on boot apparent regression from 25.11 to 26.05
Date: Thu, 28 May 2026 12:55:14 +0000
Message-ID: <525205.c4564165160@nixpkgs.nixlore.dev>
In-Reply-To: <525205@nixpkgs.nixlore.dev>
References: <525205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525205#issuecomment-4564165160
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those systemd overrides in my `flake.nix` seem to fix or at least work around the problem. But I would rather it get fixed upstream in NixOS directly:

```
  # to prevent usb/network races
  systemd.services.upsdrv = {
    after = pkgs.lib.mkForce [
      "systemd-udev-settle.service"
      "local-fs.target"
    ];

    wants = [
      "systemd-udev-settle.service"
    ];

    serviceConfig = {
      Restart = "on-failure";
      RestartSec = "10s";
      StartLimitIntervalSec = "2min";
      StartLimitBurst = 20;
    };
  };

  systemd.services.upsd = {
    after = pkgs.lib.mkForce [
      "network-online.target"
      "upsdrv.service"
    ];

    wants = [
      "network-online.target"
      "upsdrv.service"
    ];

    # Do not require upsdrv hard, or one early USB failure
    # can permanently fail upsd during boot.
    requires = pkgs.lib.mkForce [ ];

    serviceConfig = {
      Restart = "on-failure";
      RestartSec = "10s";
      StartLimitIntervalSec = "2min";
      StartLimitBurst = 20;
    };
  };

  systemd.services.upsmon = {
    after = pkgs.lib.mkForce [
      "upsd.service"
    ];

    wants = [
      "upsd.service"
    ];

    serviceConfig = {
      Restart = "on-failure";
      RestartSec = "10s";
      StartLimitIntervalSec = "2min";
      StartLimitBurst = 20;
    };
  };
```
