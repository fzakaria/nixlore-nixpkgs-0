From: "xerz-one" <xerz-one@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: version 49.1 unable to start
Date: Sat, 29 Nov 2025 19:59:34 +0000
Message-ID: <463561.c3591903318@nixpkgs.nixlore.dev>
In-Reply-To: <463561@nixpkgs.nixlore.dev>
References: <463561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463561#issuecomment-3591903318
X-GitHub-Login: xerz-one
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc/systemd/system/display-manager.service
```ini
[Unit]
After=acpid.service systemd-logind.service systemd-user-sessions.service rc-local.service systemd-machined.service systemd-user-sessions.service getty@tty7.service plymouth-quit.service plymouth-start.service acpid.service systemd-logind.service systemd-user-sessions.service
Conflicts=getty@tty7.service plymouth-quit.service
Description=Display Manager
OnFailure=plymouth-quit.service
StartLimitBurst=3
StartLimitIntervalSec=30
Wants=systemd-machined.service accounts-daemon.service

[Service]
Environment="GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/14gpjiaspx4kqmyxj9py97wax6h2md5v-xserver.conf -xkbdir /nix/store/7wsmazsqwzymisckkrnhhrnifnfzs2s3-xkeyboard-config-2.44/etc/X11/xkb -logfile /dev/null -nolisten tcp"
Environment="LOCALE_ARCHIVE=/nix/store/jlr1a5xig4v99p3n9nns60rnn11qqw95-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/dazca9c5llw41ymz71xkd7hiay7p8zl9-orca-48.2/bin:/nix/store/4ikvwxan7g21jg9y1smq1l4b6p4mf0lx-gnome-session-48.0/bin:/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin:/nix/store/392hs9nhm6wfw4imjllbvb1wil1n39qx-findutils-4.10.0/bin:/nix/store/l2wvwyg680h0v2la18hz3yiznxy2naqw-gnugrep-3.11/bin:/nix/store/4rpiqv9yr2pw5094v4wc33ijkqjpm9sa-gnused-4.9/bin:/nix/store/ksz6ygnl9f1l6jff3mwmjsmw7qyyxa59-systemd-257.7/bin:/nix/store/dazca9c5llw41ymz71xkd7hiay7p8zl9-orca-48.2/sbin:/nix/store/4ikvwxan7g21jg9y1smq1l4b6p4mf0lx-gnome-session-48.0/sbin:/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/sbin:/nix/store/392hs9nhm6wfw4imjllbvb1wil1n39qx-findutils-4.10.0/sbin:/nix/store/l2wvwyg680h0v2la18hz3yiznxy2naqw-gnugrep-3.11/sbin:/nix/store/4rpiqv9yr2pw5094v4wc33ijkqjpm9sa-gnused-4.9/sbin:/nix/store/ksz6ygnl9f1l6jff3mwmjsmw7qyyxa59-systemd-257.7/sbin"
Environment="TZDIR=/nix/store/f7yb9lhi1z8dk4x8gy3c5xf3gvn3yi1s-tzdata-2025b/share/zoneinfo"
Environment="XDG_DATA_DIRS=/nix/store/5h2y1k3yswnz6msr3nbh516hlw2wr893-gdm-48.0/share:/nix/store/5lribqlhpr8qlazx2iyykckc0d5n9cji-desktops/share:/nix/store/ha92dzdxjhp50hphlrg0njzdb52macp6-gnome-control-center-48.2/share:/nix/store/aq22i4gif11alyajks6h96yhjzdmmpdc-adwaita-icon-theme-48.0/share:/nix/store/4p23j3lk2knjl50lim4zfqlc9cddlfb4-hicolor-icon-theme-0.18/share"
X-RestartIfChanged=false
BusName=org.gnome.DisplayManager
EnvironmentFile=-/etc/locale.conf
ExecReload=/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin/kill -SIGHUP $MAINPID
ExecStart=/nix/store/n58cpg85qjzr17ryp9ia8b1k233fzihh-unit-script-display-manager-start/bin/display-manager-start 
ExecStartPre=/nix/store/s3yzr8pid7xfvqwagr55xr29v9yb1mjh-unit-script-display-manager-pre-start/bin/display-manager-pre-start
IgnoreSIGPIPE=no
KeyringMode=shared
KillMode=mixed
Restart=always
RestartSec=200ms
StandardError=inherit
SyslogIdentifier=display-manager
```
...why does my DM service unit use `gnome-session-48.0` and `gdm-48.0`? `gdm --version` acts as expected:
```console
GDM 49.2
```
and its path is, of course, `/nix/store/pdmz81rrflpnnd7caf86c8cx54cz7xld-gdm-49.2/bin/gdm`
