From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Mon, 01 Jun 2026 17:44:26 +0000
Message-ID: <526488.c4595063342@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4595063342
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `/etc/wpa_supplicant` is actually less specific than `/etc/wpa_supplicant/home.conf`. So I can imagine SystemD doing some topological ordering.
```bash
sudo systemctl show wpa_supplicant-wlan0.service | rg Bind
```
```
BindPaths=/etc/wpa_supplicant:/etc/wpa_supplicant:rbind /run/wpa_supplicant:/run/wpa_supplicant:rbind /proc/sys/net:/proc/sys/net:rbind /dev/rfkill:/dev/rfkill:rbind /run/dbus:/run/dbus:rbind
BindReadOnlyPaths=/nix/store:/nix/store:rbind /etc:/etc:rbind /etc/wpa_supplicant/home.conf:/etc/wpa_supplicant/home.conf:rbind
BindLogSockets=yes
```
`/etc/wpa_supplicant/imperative.conf` have no associated mount so it falls under `/etc/wpa_supplicant` which is mounted as read-write and thus have access.
```text
/
├── /etc                <- (ro Bind)
│   ├── wpa_supplicant  <- (rw Bind)
│   │   ├── home.conf   <- (ro Bind)
│   │   └── ... (rest as read-write)
│   └── ... (others as read-only)
├── /run
│   ├── dbus            <- (rw Bind)
│   └── wpa_supplicant  <- (rw Bind)
├── /proc/sys/net     <- (rw Bind)
├── /dev/rfkill       <- (rw Bind)
└── /nix/store        <- (ro Bind)
    └── ... (also as read-only)
```
