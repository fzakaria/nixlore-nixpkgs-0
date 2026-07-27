From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: Unable to access library directories outside CWD
Date: Mon, 27 Jul 2026 03:27:20 +0000
Message-ID: <546083.c5086966032@nixpkgs.nixlore.dev>
In-Reply-To: <546083@nixpkgs.nixlore.dev>
References: <546083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546083#issuecomment-5086966032
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I really just don't understand what's different about your setup, for example here's mine. I'm using a unix socket as well.

```service
[Unit]
After=mnt-share-music.mount mnt-share-christmas\x2dmusic.mount network.target
Description=Navidrome Media Server
Wants=mnt-share-music.mount mnt-share-christmas\x2dmusic.mount

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/3qw6dr3h8fzyf7l0zkhf71c0641ja491-glibc-locales-2.42-67/lib/locale/locale-archive"
Environment="PATH=/nix/store/yvzyrsv7fl33zmi2a1nx730hsz7qyyia-coreutils-9.11/bin:/nix/store/9zccmi36wn8g36pvxdg6m7j1gg5ml0xg-findutils-4.10.0/bin:/nix/store/9v1503vs5vnfmk2j26qdqyiqyw6c701w-gnugrep-3.12/bin:/nix/store/ipz8k2pj3k6klkpflrxl3yphvp9vkgrw-gnused-4.10/bin:/nix/store/vv5bna641lxwxm0nqgy20134y7wivsvp-systemd-260.2/bin:/nix/store/yvzyrsv7fl33zmi2a1nx730hsz7qyyia-coreutils-9.11/sbin:/nix/store/9zccmi36wn8g36pvxdg6m7j1gg5ml0xg-findutils-4.10.0/sbin:/nix/store/9v1503vs5vnfmk2j26qdqyiqyw6c701w-gnugrep-3.12/sbin:/nix/store/ipz8k2pj3k6klkpflrxl3yphvp9vkgrw-gnused-4.10/sbin:/nix/store/vv5bna641lxwxm0nqgy20134y7wivsvp-systemd-260.2/sbin"
Environment="TZDIR=/nix/store/0b455mlfwh3p7jnjl18njwsmdrr1ban1-tzdata-2026b/share/zoneinfo"
BindPaths=/var/lib/navidrome
BindPaths=/var/lib/navidrome/cache
BindReadOnlyPaths=/mnt/share/music
BindReadOnlyPaths=/nix/store/30wqfg7d7nxlqmlnxad14s2r775bq5mw-nss-cacert-3.125/etc/ssl/certs/ca-bundle.crt:/etc/ssl/certs/ca-certificates.crt
BindReadOnlyPaths=/nix/store
BindReadOnlyPaths=/etc
BindReadOnlyPaths=/mnt/share/music/general
BindReadOnlyPaths=/run/systemd/resolve/stub-resolv.conf
BindReadOnlyPaths=/run/systemd/resolve/resolv.conf
CapabilityBoundingSet=
EnvironmentFile=/run/agenix/navidrome.env
ExecStart=/nix/store/ifxbvhf9xz658p4k618m5qs1c1pm72d9-navidrome-0.63.2/bin/navidrome --configfile /nix/store/a36s53irqm2acahn84hf4dl1rlwcmfzz-navidrome.json

Group=navidrome
LockPersonality=true
MemoryDenyWriteExecute=false
PrivateDevices=true
PrivateUsers=true
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ReadWritePaths=
RestrictAddressFamilies=AF_UNIX
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
RestrictNamespaces=true
RestrictRealtime=true
RootDirectory=/run/navidrome
RuntimeDirectory=navidrome
StateDirectory=navidrome
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged
UMask=0066
User=navidrome
WorkingDirectory=/var/lib/navidrome

[Install]
WantedBy=multi-user.target
```
