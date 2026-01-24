From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeipmi: enable for darwin; nut: enable for darwin
Date: Sat, 24 Jan 2026 20:12:50 +0000
Message-ID: <483240.c3795450155@nixpkgs.nixlore.dev>
In-Reply-To: <483240@nixpkgs.nixlore.dev>
References: <483240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483240#issuecomment-3795450155
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SLURM failures are unrelated to this patch. Confirmed the `nut` service can be successfully used on MacOS using the following nix-darwin snippet.

```
{ lib, pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.nut
  ];

  environment.etc."nut/nut.conf".text = ''
    MODE = netclient
  '';

  environment.etc."nut/upsmon.conf".text = ''
    MINSUPPLIES 1
    MONITOR TEST-UPS@SERVER-HOST 1 USERNAME PASSWORD slave
    NOTIFYCMD ${pkgs.nut}/bin/upssched
    NOTIFYFLAG ONBATT SYSLOG+EXEC
    NOTIFYFLAG ONLINE SYSLOG+EXEC
    NOTIFYFLAG LOWBATT SYSLOG+EXEC
    POWERDOWNFLAG /var/lib/nut/upsmon.powerdown
    RUN_AS_USER root
    SHUTDOWNCMD /sbin/shutdown -h now
  '';

  environment.etc."nut/upssched.conf".text = ''
    CMDSCRIPT /etc/nut/upssched-cmd
    PIPEFN /var/lib/nut/upssched.pipe
    LOCKFN /var/lib/nut/upssched.lock

    AT ONBATT * START-TIMER onbatt 300
    AT ONLINE * CANCEL-TIMER onbatt
    AT LOWBATT * EXECUTE lowbatt
  '';

  environment.etc."nut/upssched-cmd".text = ''
    #!/bin/sh
    case "$1" in
      onbatt)
        /sbin/shutdown -h now "UPS on battery"
        ;;
      lowbatt)
        /sbin/shutdown -h now "UPS battery low"
        ;;
      *)
        exit 0
        ;;
    esac
  '';

  system.activationScripts.postActivation.text = lib.mkAfter ''
    mkdir -p /var/lib/nut
    chmod 700 /var/lib/nut
    chmod 755 /etc/nut/upssched-cmd
  '';

  launchd.daemons.nut-upsmon = {
    serviceConfig = {
      ProgramArguments = [
        "${pkgs.nut}/sbin/upsmon"
        "-D"
      ];
      RunAtLoad = true;
      KeepAlive = true;
      EnvironmentVariables = {
        NUT_CONFPATH = "/etc/nut";
        NUT_STATEPATH = "/var/lib/nut";
        # Silence upsnotify warning; consider enabling a launchd-capable notifier in NUT if desired.
        NUT_QUIET_INIT_UPSNOTIFY = "true";
      };
      StandardOutPath = "/var/log/upsmon.log";
      StandardErrorPath = "/var/log/upsmon.log";
    };
  };
}
```
