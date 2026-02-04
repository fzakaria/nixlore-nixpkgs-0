From: "aktau" <aktau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: pcsx2-qt binary does not take command-line arguments.
Date: Wed, 04 Feb 2026 11:25:41 +0000
Message-ID: <486382.c3846880418@nixpkgs.nixlore.dev>
In-Reply-To: <486382@nixpkgs.nixlore.dev>
References: <486382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486382#issuecomment-3846880418
X-GitHub-Login: aktau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @matteo-pacini, thanks for testing it  yourself.

There is nothing really special about my setup, apart from it coming from unstable. The only mention of the package in my config is for the ExecStart: `${pkgsUnstable.pcsx2}/bin/pcsx2-qt -bigpicture -logfile /var/log/pcsx2.log`. Where `pkgsUnstable` is:
```nix
  pkgsUnstableSrc = fetchTarball {
    # https://github.com/nixos/nixpkgs/tree/nixos-unstable @ 2026-01-13 / 23:43.
    url = "https://github.com/nixos/nixpkgs/archive/ffbc9f8cbaacfb331b6017d5a5abb21a492c9a38.tar.gz";
    sha256 = "0fvbizl7j5rv2rf8j76yw0xb3d9l06hahkjys2a7k1yraznvnafm";
    name = "source";
  };

  pkgsUnstable = import pkgsUnstableSrc { };
```
(That has is a few weeks old now I think, I should update it.)

> @aktau Works fine from latest master - could it be a quirk of your setup?

It's possible that pcsx2 tries to initialize a window (talk to X11/Wayland/...) even before handling `-help`. This might explain the difference. I assume there is an active X11 (`DISPLAY`) or Wayland server in your session.

This would be a PCSX2 issue, not a NixOS issue, then.

Now to the part where I first (think I) observed this: running pcsx2 under gamescope. My command-line looks like this:
```
ExecStart=/nix/store/zqp8xbxp4jmgwj1f9s80j61vnslhklgr-gamescope-3.16.17/bin/gamescope --backend=drm -- /nix/store/z930k2aacx9jz2xh32clljdx5b4h2irc-pcsx2-2.6.0/bin/pcsx2-qt -fullscreen -bigpicture -logfile /var/log/pcsx2.log
```
It just seems to ignore the `-fullscreen` flag and doesn't log to `/var/log/pcsx2.log`. Rather it logs to its default location somewhere under `~$USER/.config/PCSX2/...`

I've tried switching to cage (wayland), and it **does** seem to respect the `-fullscreen` flag, because it crashes immediately. https://github.com/cage-kiosk/cage/issues/471.

So I don't know what's going on, given that `ps aux` output of the (bad) gamescope instance shows it has received the arguments:
```
$ ps aux | grep pcsx2
gaming     10562  6.3  0.5 798492 82116 tty1     S<sl+ 12:24   0:00 /nix/store/zqp8xbxp4jmgwj1f9s80j61vnslhklgr-gamescope-3.16.17/bin/gamescope --backend=drm -- /nix/store/6y33skr9ria5b8vibvz06gi8b0k735r4-gamemode-1.8.2/bin/gamemoderun /nix/store/z930k2aacx9jz2xh32clljdx5b4h2irc-pcsx2-2.6.0/bin/pcsx2-qt -bigpicture -logfile /var/log/pcsx2.log
gaming     10655  0.0  0.0   6388  3504 tty1     S+   12:24   0:00 /nix/store/zqp8xbxp4jmgwj1f9s80j61vnslhklgr-gamescope-3.16.17/bin/gamescopereaper -- /nix/store/6y33skr9ria5b8vibvz06gi8b0k735r4-gamemode-1.8.2/bin/gamemoderun /nix/store/z930k2aacx9jz2xh32clljdx5b4h2irc-pcsx2-2.6.0/bin/pcsx2-qt -bigpicture -logfile /var/log/pcsx2.log
gaming     10657 10.6  1.6 7071280 268572 tty1   Sl+  12:24   0:01 /nix/store/z930k2aacx9jz2xh32clljdx5b4h2irc-pcsx2-2.6.0/bin/pcsx2-qt -bigpicture -logfile /var/log/pcsx2.log
```
All that to say: I'm likely wrong, and this is an issue in other components. Sorry about the noise.
