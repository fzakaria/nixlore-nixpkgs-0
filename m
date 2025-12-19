From: "lgehr" <lgehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: sunshine cannot launch any app
Date: Fri, 19 Dec 2025 22:53:30 +0000
Message-ID: <463989.c3676933981@nixpkgs.nixlore.dev>
In-Reply-To: <463989@nixpkgs.nixlore.dev>
References: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989#issuecomment-3676933981
X-GitHub-Login: lgehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` 
 services.sunshine = {
    enable = true;
    autoStart = false;
    capSysAdmin = true;
    openFirewall = true;

		settings = {
			sunshine_name = "sunny_eishalle";
		};

    applications = {
      env = {
        PATH = "$(PATH):$(HOME)/.local/bin";
      };
      apps = [
        {
          name = "Launch BigSteam";
          detached = [
            "${lib.getExe pkgs.steam} steam://open/bigpicture"
          ];
					undo = "${lib.getExe pkgs.steam} steam://close/bigpicture";
          auto-detach = true;
          wait-all = true;
          exit-timeout = 5;
          image-path = "steam.png";
        }
      ];
    };
  };
```

but 

```
cat /etc/systemd/user/sunshine.nix

[Unit]
 After=graphical-session.target
 Description=Self-hosted game stream host for Moonlight
 PartOf=graphical-session.target
 StartLimitBurst=5
 StartLimitIntervalSec=500
 Wants=graphical-session.target

  [Service]
 Environment="LOCALE_ARCHIVE=/nix/store/3bhbi8r5dx9xj6h6gz1zd62cd315z39y-glibc-locales-2.40-66/lib/locale/locale-archive"
 Environment="TZDIR=/nix/store/xaa75rd44q62nc9mrbvym9d1m6gy0fj8-tzdata-2025b/share/zoneinfo"
 ExecStart="/run/wrappers/bin/sunshine"
 Restart=on-failure
 RestartSec=5s

```
