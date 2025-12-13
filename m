From: "arthurrump" <arthurrump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Sat, 13 Dec 2025 18:36:59 +0000
Message-ID: <469340.c3649695490@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3649695490
X-GitHub-Login: arthurrump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pipe that is left behind (probably due to https://github.com/OpenTabletDriver/OpenTabletDriver/issues/3804) is owned by `gdm-greeter`:

```
> l /tmp
...
srwxr-xr-x  1 gdm-greeter gdm      0 13 dec 17:04 CoreFxPipe_OpenTabletDriver.Daemon
```

I don't know if the service is supposed to be started for GDM, especially since the normal user service seems to want to start before the GDM-owned service is stopped:

```
> journalctl -b 0 | grep 'tablet driver\|otd-daemon'
dec 13 17:04:53 blipa systemd[2331]: Started Open source, cross-platform, user-mode tablet driver.
dec 13 17:04:55 blipa otd-daemon[2507]: [Detect:Info]        Searching for tablets...
dec 13 17:04:55 blipa otd-daemon[2507]: [Detect:Debug]        Searching for tablet 'Acepen AP1060'
...
dec 13 17:04:55 blipa otd-daemon[2507]: [Detect:Debug]        Searching for tablet 'XP-Pen Star G960S'
dec 13 17:04:55 blipa otd-daemon[2507]: [Detect:Info]        No tablets were detected.
dec 13 17:06:41 blipa systemd[3297]: Started Open source, cross-platform, user-mode tablet driver.
dec 13 17:06:41 blipa otd-daemon[3431]: OpenTabletDriver Daemon is already running.
dec 13 17:06:51 blipa systemd[2331]: Stopping Open source, cross-platform, user-mode tablet driver...
dec 13 17:06:51 blipa systemd[2331]: Stopped Open source, cross-platform, user-mode tablet driver.
```
