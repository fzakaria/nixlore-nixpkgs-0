From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libusb1 as a dependency to platformio's chroot
Date: Fri, 14 Aug 2026 09:14:56 +0000
Message-ID: <493365.c5291605545@nixpkgs.nixlore.dev>
In-Reply-To: <493365@nixpkgs.nixlore.dev>
References: <493365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493365#issuecomment-5291605545
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on x86_64-linux, against real hardware (ESP32-S3-DevKitC-1 over its
built-in USB JTAG). This is worth more than "a simple missing dependency":
without it openocd does not start at all, so ESP32 debugging through PlatformIO
is completely broken, not merely degraded.

Before, on current master:

```
$ platformio pkg exec -p platformio/tool-openocd-esp32 -- openocd -f board/esp32s3-builtin.cfg
openocd: error while loading shared libraries: libusb-1.0.so.0: cannot open
shared object file: No such file or directory
```

With `libusb1` added to the FHS env, same command, same board:

```
Info : esp_usb_jtag: Device found. Base speed 40000KHz, div range 1 to 255
Info : JTAG tap: esp32s3.cpu0 tap/device found: 0x120034e5 (mfg: 0x272 (Tensilica))
Info : JTAG tap: esp32s3.cpu1 tap/device found: 0x120034e5 (mfg: 0x272 (Tensilica))
Info : starting gdb server for esp32s3.cpu0 on 3333
Info : [esp32s3.cpu0] Target halted, PC=0x40377D52
```

`zlib` resolves fine in both cases, so the FHS env is otherwise working —
`libusb` is the only thing missing.

Possibly why this went unnoticed for so long: the generic `tool-openocd` used
by the `nordicnrf52` and `nxplpc` platforms ships its own `libusb-1.0.so.0`
under `libexec/` and finds it via RPATH. Only `tool-openocd-esp32` relies on
the environment to provide it.
