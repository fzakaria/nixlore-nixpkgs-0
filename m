From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reframe: fix eval error in option definition
Date: Fri, 30 Oct 2026 01:30:54 +0000
Message-ID: <580760.c6512704782@nixpkgs.nixlore.dev>
In-Reply-To: <580760@nixpkgs.nixlore.dev>
References: <580760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580760#issuecomment-6512704782
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bitbloxhub After all this, the following config

```
  services.reframe = {
    enable = true;
    configs = {
      main = {
        reframe = {
          card = "card1";
          connector = "HDMI-A-2";
          rotation = 0;
          desktop-width = 1920;
          desktop-height = 1080;
          default-width = 1920;
          default-height = 1080;
          resize = true;
          cursor = true;
          wakeup = true;
          damage = "cpu";
          fps = 30;
        };
        vnc = {
          ip = "0.0.0.0";
          port = 5933;
          password = "cheddar";
          type = "libvncserver";
        };
      };
    };
  };
```

It produces the following configuration in `/etc/reframe/main.conf`

```
[reframe]
card=card1
connector=HDMI-A-2
cursor=true
damage=cpu
default-height=1080
default-width=1920
desktop-height=1080
desktop-width=1920
fps=30
resize=true
rotation=0
wakeup=true

[vnc]
ip=0.0.0.0
password=cheddar
port=5933
type=libvncserver
```

It also produces an invalid systemd service file in the system which does nothing as it contains no ExecStart, or anything really.

```
$ systemctl status reframe-server@main.service 
○ reframe-server@main.service
     Loaded: bad-setting (Reason: Unit reframe-server@main.service has a bad unit file setting.)
     Active: inactive (dead)

Oct 30 01:25:40 impossible systemd[1]: reframe-server@main.service: Cannot add dependency job, ignoring: Unit reframe-server@main.service has a bad unit file setting.
```

```
$ systemctl cat reframe-server@main.service 
# /etc/systemd/system/reframe-server@main.service -> /nix/store/b5752a338vm2r9x9zvja2r6mdb5sp9ma-unit-reframe-server-main.service/reframe-server@main.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/6awpfcv4lkmk67qf6ca73m076zcfbczp-glibc-locales-2.44-57/lib/locale/locale-archive"
Environment="PATH=/nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin:/nix/store/99v13ig4382mngi6ggf0csqi7rfa04j5-findutils-4.11.0/bin:/nix/store/c3f45pxlb81gzz4w1nym7lpznfypva7s-gnugrep-3.12/bin:/nix/store/9wc73n5izv0m7ppjbibi4hbr68rba1lj-gnused-4.10/bin:/nix/store/6qqq5prql4952z0wfm5ymjfr7cx4ab7z-systemd-262/bin:/nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.>
Environment="TZDIR=/nix/store/fsrw69w5mx838p7xydbdvywhwl6wnbjw-tzdata-2026e/share/zoneinfo"

[Install]
WantedBy=multi-user.target
```

Have you ever used or tested this program?
