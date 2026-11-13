From: "LeonarddeR" <LeonarddeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brltty: initrd support; optional bluetooth/python/tcl
Date: Fri, 13 Nov 2026 17:05:25 +0000
Message-ID: <544358.c6859636090@nixpkgs.nixlore.dev>
In-Reply-To: <544358@nixpkgs.nixlore.dev>
References: <544358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544358#issuecomment-6859636090
X-GitHub-Login: LeonarddeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it on a Raspberry Pi 5 (aarch64-linux, systemd initrd, linux_rpi 6.18, nixos-26.05) with an APH Mantis Q40 on USB. I took the package and module from this PR's head (26df79e).

**What works**

- The package and the initrd build on aarch64-linux. The initrd grew from 27M to 28M. In the initrd, `bin/brltty` and its drivers reference only glibc and ncurses.
- BRLTTY in the initrd finds the display over USB about a second after it starts. After switch-root, the booted system's BRLTTY takes the display over.

**Suggestion: start BRLTTY quietly in the initrd**

BRLTTY shows a start message ("BRLTTY 6.9.1 rev …") for 4 seconds when it reaches a display. It only acts on SIGTERM once that message has ended. On this machine the root file system is ready well within those 4 seconds, so the stop request at switch-root always arrives during the message.

That delayed switch-root a lot. Without BRLTTY in the initrd, switch-root happens at 4.3 s. With this PR it happened at 8.7 s and at 12.5 s in two boots. `brltty -C` itself is fast: it only sends SIGTERM, and returned in 0.5 s when I timed it. The wait is in the running BRLTTY.

It can get much worse if someone presses a key on the display while the message shows. Panning back puts the message on hold, and BRLTTY then waits 1,000,000 ms before it looks again (`Programs/message.c`, line 574). I ran into this in the booted system: I panned to check whether the display responded, and it stayed on the start message. The instance ignored SIGTERM until systemd killed it. In the initrd, the same thing would delay boot until the unit's stop timeout. A braille user is quite likely to press a key exactly when the start message appears.

Setting `BRLTTY_QUIET=yes` fixes this for me. It is the environment form of `-q`/`--quiet`, which makes BRLTTY skip the start message (`Programs/config.c`, line 2105). The unit already passes `-E`, so one line in its `environment` is enough:

```nix
BRLTTY_QUIET = "yes";
```

With that, BRLTTY in the initrd stops 0.7 s after the stop request, and switch-root happens at 5.8 s. The display shows the console straight away, which is also a clear sign that BRLTTY is running. A short `TimeoutStopSec` on the unit could serve as a safety net for any other message that is on the display at switch-root. I have not tested that.

**Smaller point: the `kernelModules` description**

The description says `usbhid` and `hid_generic` bind USB HID displays. The default `initrd.package` is built with `systemdSupport = false`, though. BRLTTY's configure only builds its Linux HID support (hidraw, `hid:` devices) when it finds libudev (`configure.ac`, around line 1581). So this build has no hidraw support, and it reaches USB displays through usbfs instead.

`usbhid` actually claims the display's first interface before BRLTTY does, and BRLTTY takes it back. It logs "USB interface in use: 0 (usbhid)" and "USB configuration set error 16", and then works fine. As far as I can tell, BRLTTY itself doesn't need `usbhid` and `hid_generic`, so the description might be clearer if it said so. On the Pi kernel both are built in anyway.
