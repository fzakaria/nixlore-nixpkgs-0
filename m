From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Thu, 20 Nov 2025 18:49:03 +0000
Message-ID: <460445.c3559555514@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3559555514
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look and found that NixOS:

* ...uses upstream NUT udev rules with `MODE="664", GROUP="nobody"`. (So the "nobody" group has read+write permissions and the rest of the world has read-only permissions.)
* ...runs the upsmon service as "nutmon".
* ...runs the remaining services as "root" (upsd=`upsd -u root`, upsdrv=`upsdrvctl -u root start`, ups-killpower=`upsdrvctl shutdown`)).

I then assume that:
* upsmon works because all USB UPSes are world-readable (via NUT udev rules).
* the remaining services don't need the udev rules because they run as root.

I had a look on my server with an UPS attached over USB and it confirms the udev rules situation:

```
$ lsusb | grep UPS
Bus 007 Device 005: ID 0463:ffff MGE UPS Systems UPS

$ ls -l /dev/bus/usb/007/005
crw-rw-r-- 1 root nogroup 189, 772 Nov 20 19:07 /dev/bus/usb/007/005
```
