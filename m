From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: 3.1.6 -> 3.2.0
Date: Mon, 10 Aug 2026 19:46:19 +0000
Message-ID: <547727.c5245156292@nixpkgs.nixlore.dev>
In-Reply-To: <547727@nixpkgs.nixlore.dev>
References: <547727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547727#issuecomment-5245156292
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the udev rules are picked up when the package is added to my system.

`udevadm cat` lists the new file with it's matching content.

```
# /etc/udev/rules.d/99-tuxbox-modemmanager.rules -> /nix/store/9x1v9yap8ks0746d8mh55n8pb3nxachx-udev-rules/99-tuxbox-modemmanager.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="c251", ATTRS{idProduct}=="2005", ENV{ID_MM_DEVICE_IGNORE}="1"
SUBSYSTEM=="tty", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="5740", ENV{ID_MM_DEVICE_IGNORE}="1"
```
