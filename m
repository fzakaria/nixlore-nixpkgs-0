From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Mon, 01 Jun 2026 18:04:32 +0000
Message-ID: <526488.c4595206999@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4595206999
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps, relevant output of `sudo nsenter --target $(pidof wpa_supplicant) --mount $(readlink -f =findmnt)`

```plain
TARGET                                    SOURCE                                             FSTYPE     OPTIONS
/                                         tmpfs[/wpa_supplicant]                             tmpfs      ro,nosuid,nodev,size=16335708k,mode=755
|-/root                                   tmpfs[/systemd/inaccessible/dir]                   tmpfs      ro,nosuid,nodev,noexec,size=16335708k,mode=755
|-/run                                    tmpfs                                              tmpfs      rw,nosuid,nodev,size=13068568k,nr_inodes=819200,mode=755
| |-/run/dbus                             tmpfs[/dbus]                                       tmpfs      rw,nosuid,nodev,size=16335708k,mode=755
| | ...
| `-/run/wpa_supplicant                   tmpfs[/wpa_supplicant]                             tmpfs      rw,nosuid,nodev,size=16335708k,mode=755
|   ...
|-/dev                                    tmpfs                                              tmpfs      ro,nosuid,noexec,size=4096k,nr_inodes=65536,mode=755
| ...
|-/etc                                    /dev/sdXX[/nixos/etc]                              btrfs      ro,nosuid,relatime,space_cache,subvolid=269,subvol=/nixos
| `-/etc/wpa_supplicant                   /dev/sdXX[/nixos/etc/wpa_supplicant]               btrfs      rw,nosuid,relatime,space_cache,subvolid=269,subvol=/nixos
|   `-/etc/wpa_supplicant/home.conf       /dev/sdXX[/nixos/etc/wpa_supplicant/home.conf]     btrfs      ro,nosuid,relatime,space_cache,subvolid=269,subvol=/nixos
...
```
