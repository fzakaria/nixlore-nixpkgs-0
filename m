From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brltty: initrd support; optional bluetooth/python/tcl
Date: Sat, 05 Dec 2026 20:33:51 +0000
Message-ID: <544358.c7444923766@nixpkgs.nixlore.dev>
In-Reply-To: <544358@nixpkgs.nixlore.dev>
References: <544358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544358#issuecomment-7444923766
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeonarddeR Thanks a lot for testing this on aarch64 and for tracking down the switch-root delay — that's a great find.

I've pushed both changes:

- The initrd unit now sets `BRLTTY_QUIET = "yes"`, plus `TimeoutStopSec = "5s"` as the safety net you suggested, so a message held by a key press can't stall switch-root for the default stop timeout.
- `usbhid` and `hid_generic` are dropped from the `kernelModules` default, so it's only `uinput` now. The description explains that the initrd package has no udev, and so no hidraw, so USB displays (HID ones included) go through usbfs. Those modules only matter if someone overrides the package with `systemdSupport = true`.

I also rebased onto `staging-nixos`, now that #544333 is merged. Scripted initrd has since been removed there, and with it `boot.initrd.systemd.enable`, so I dropped the systemd-initrd guard and the assertion. `initrd.enable` now simply defaults to `services.brltty.enable`.
