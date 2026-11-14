From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add libraries needed for Remote Play Together to Steam environment
Date: Sat, 14 Nov 2026 21:37:59 +0000
Message-ID: <582780.c6884584048@nixpkgs.nixlore.dev>
In-Reply-To: <582780@nixpkgs.nixlore.dev>
References: <582780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582780#issuecomment-6884584048
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done more testing, and I think that steam (SteamRT3) doesn't launch `streaming_client` within a pressure vessel container. This means that `streaming_client` does not run in the runtime's environment, and it can't load libraries that aren't in the fhsenv (except for those in .steam/root/steamrt64, because its RUNPATH is $ORIGIN).

These are the steps I followed:

  Namespace investigation
This was done using this PR's steam package, so that a working Remote Play Together session could be established
```
[dec@radiance-nixos:~][3]$ pstree  -p $(pidof streaming_client) 164701
-+= 164701 dec /run/current-system/sw/bin/zsh
 \-+= 207543 dec /nix/store/z0ddzd81dfmh1bf113zdmyj91vvyrjyc-bubblewrap-0.11.2/bin/bwrap --dev-bind /dev /dev --proc /proc --chdir /home/dec --die-with-parent --bind /nix /nix --tmpfs /tmp --tmpfs /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/etc --tmpfs /etc --symlink /
   \-+- 207551 dec bash /home/dec/.local/share/Steam/steam.sh -srt-logger-opened
     \-+- 207591 dec /home/dec/.local/share/Steam/steamrt64/steam -srt-logger-opened
       \-+- 207887 dec /home/dec/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/pressure-vessel/libexec/steam-runtime-tools-0/srt-client-container --pv-option=--terminate-idle-timeout=120 --pv-option=--terminate-timeout=2 -- /home/dec/.local/share/Steam/steamrt64/stea
         \-+- 207898 dec /home/dec/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/pressure-vessel/libexec/steam-runtime-tools-0/x86_64-linux-gnu-srt-launcher-service --alongside-steam --bus-name=com.steampowered.PressureVessel.LaunchAlongsideSteam.Instance207887
           \-+= 236640 dec /home/dec/.local/share/Steam/steamrt64/pv-runtime/steam-runtime-steamrt/bin/steam-runtime-supervisor --terminate-when-signaled --edit-env-fd=139 -- /bin/sh -c /home/dec/.local/share/Steam/steamrt64/steam-launch-wrapper -- /home/dec/.local/share/Steam/steam
             \-+- 236641 dec /home/dec/.local/share/Steam/steamrt64/reaper SteamLaunch AppId=5401090 -- /home/dec/.local/share/Steam/steamrt64/streaming_client --universe 1 --realm 1 --steamid [...]
               \--- 236642 dec /home/dec/.local/share/Steam/steamrt64/streaming_client --universe 1 --realm 1 --steamid [...]

[dec@radiance-nixos:~][3]$ pstree -p $(pidof streaming_client) 164701 | sed -E 's/.* ([0-9]+) dec.*/\1/' | xargs -I{} ls -l /proc/{}/ns/mnt
lrwxrwxrwx 1 dec users 0 14 nov 20.24 /proc/164701/ns/mnt -> 'mnt:[4026531832]'
lrwxrwxrwx 1 dec users 0 14 nov 20.18 /proc/207543/ns/mnt -> 'mnt:[4026531832]'
lrwxrwxrwx 1 dec users 0 14 nov 20.06 /proc/207551/ns/mnt -> 'mnt:[4026533567]'
lrwxrwxrwx 1 dec users 0 14 nov 20.16 /proc/207591/ns/mnt -> 'mnt:[4026533567]'
lrwxrwxrwx 1 dec users 0 14 nov 20.24 /proc/207887/ns/mnt -> 'mnt:[4026533567]'
lrwxrwxrwx 1 dec users 0 14 nov 20.15 /proc/207898/ns/mnt -> 'mnt:[4026533567]'
lrwxrwxrwx 1 dec users 0 14 nov 21.03 /proc/236640/ns/mnt -> 'mnt:[4026533567]'
lrwxrwxrwx 1 dec users 0 14 nov 21.03 /proc/236641/ns/mnt -> 'mnt:[4026533567]'
lrwxrwxrwx 1 dec users 0 14 nov 21.03 /proc/236642/ns/mnt -> 'mnt:[4026533567]'
```
Comparing mounts with a native linux game (Devil Daggers, which runs on srt-v1 in a srt-v2 container)
```
[dec@radiance-nixos:~][3]$ findmnt -N $(pidof streaming_client) --target=/usr
TARGET SOURCE                                                                                       FSTYPE OPTIONS
/usr   /dev/nvme0n1p7[/nix/store/wix7gr38q7zq08sciksbcwqxys3dxa13-steam-1.0.0.85-fhsenv-rootfs/usr] btrfs  ro,nosuid,nodev,noatime,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=256,subvol=/nix

[dec@radiance-nixos:~][3]$ findmnt -N $(pidof devildaggers) --target=/usr
TARGET SOURCE                                                                                              FSTYPE OPTIONS
/usr   /dev/nvme0n1p7[/data/linuxsteam/steamapps/common/SteamLinuxRuntime_soldier/var/tmp-UCOGY3/usr] btrfs  ro,nosuid,nodev,relatime,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=268,subvol=/data
```
As the SteamRT3 client is the new default, it would be the right time to get this fixed.
Do you reckon that this behavior (running `streaming_client` outside pressure vessel) is intended or not?
If it's the former we should fix the fhsenv, if it's the latter we should file an issue with valve.

I'm willing to open the issue, however I would first like to know if anyone can repro the issue:
- Make sure the connecting party is using the SteamRT3 client
- Have a friend send a Remote Play Together invite _(I used another machine with a new account, on which I downloaded a free demo of a Remote Play Together-enabled game, here's a store search query matching these criteria
    https://store.steampowered.com/search/?maxprice=free&category2=44)_
- Observe the streaming client failing to open, and missing libs error messages in the logs
