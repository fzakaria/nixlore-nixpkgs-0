From: "birros" <birros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sd-image-aarch64: console=ttyAMA0 claims the Bluetooth UART on the Raspberry Pi boards the image targets
Date: Sun, 27 Sep 2026 20:50:57 +0000
Message-ID: <562651.c5859714988@nixpkgs.nixlore.dev>
In-Reply-To: <562651@nixpkgs.nixlore.dev>
References: <562651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562651#issuecomment-5859714988
X-GitHub-Login: birros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this on both a Raspberry Pi 3B+ and a Raspberry Pi 4, same symptoms as described above (`hci0` stuck `DOWN` with an all-zero MAC address, `bluetoothctl list` empty, `dmesg` showing `command tx timeout` / `BCM: Reset failed (-110)` / `BCM: Read controller features failed (-110)`).

Removing only `console=ttyAMA0,115200n8` from `boot.kernelParams` (keeping everything else) fixes it on both boards. No other change was needed.

As a minimal fix that doesn't require hardcoding the whole `kernelParams` list (which isn't future-proof, it silently diverges if this module's defaults ever change), would it make sense to move this one line behind an option that's enabled by default, e.g.:

```nix
options.sdImage.enableTTYAMA0Console = lib.mkOption {
  type = lib.types.bool;
  default = true;
  description = "Whether to add a kernel console on ttyAMA0. Disable this on boards where ttyAMA0 is wired to onboard Bluetooth hardware (e.g. Raspberry Pi 3/4), as a console there conflicts with the Bluetooth UART.";
};

config.boot.kernelParams = lib.mkIf config.sdImage.enableTTYAMA0Console [
  "console=ttyAMA0,115200n8"
];
```

That way, fixing this would just be `sdImage.enableTTYAMA0Console = false;` instead of restating the whole kernel params list with `lib.mkForce`.
