From: "dump247" <dump247@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sd-image-aarch64: console=ttyAMA0 claims the Bluetooth UART on the Raspberry Pi boards the image targets
Date: Sat, 12 Sep 2026 17:41:28 +0000
Message-ID: <562651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562651
X-GitHub-Login: dump247
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixos/modules/installer/sd-card/sd-image-aarch64.nix` sets three consoles unconditionally:

```nix
  # The serial ports listed here are:
  # - ttyS0: for Tegra (Jetson TX1)
  # - ttyAMA0: for QEMU's -machine virt
  boot.kernelParams = [
    "console=ttyS0,115200n8"
    "console=ttyAMA0,115200n8"
    "console=tty0"
  ];
```

By the module's own comment, `ttyAMA0` is there for QEMU's `-machine virt`. But everything the module actually installs is Raspberry Pi firmware — a `config.txt` with `[pi3]`, `[pi02]`, `[pi4]` and `[cm4]` sections, `u-boot-rpi3.bin` / `u-boot-rpi4.bin`, and the `bcm2710-*` / `bcm2711-*` device trees.

On those boards `ttyAMA0` is the PL011, and the PL011 is the UART the on-board Broadcom Bluetooth controller is wired to. The kernel reaches that controller over serdev, as a child device of the PL011's serial controller rather than through a tty. On a Pi 3B:

```
$ dmesg | grep -E 'ttyAMA|PL011'
Serial: AMBA PL011 UART driver
3f201000.serial: ttyAMA0 at MMIO 0x3f201000 (irq = 99, base_baud = 0) is a PL011 rev2
serial serial0: tty port ttyAMA0 registered

$ ls /sys/bus/serial/devices/
serial0 -> .../soc/3f201000.serial/3f201000.serial:0/3f201000.serial:0.0/serial0
serial0-0 -> .../soc/3f201000.serial/3f201000.serial:0/3f201000.serial:0.0/serial0/serial0-0

$ ls -l /sys/class/bluetooth/
hci0 -> .../soc/3f201000.serial/.../serial0/serial0-0/bluetooth/hci0

$ dmesg | grep -E 'hci_uart_bcm|BCM:'
hci_uart_bcm serial0-0: supply vbat not found, using dummy regulator
Bluetooth: hci0: BCM: chip id 94
```

`3f201000.serial` is the PL011 that registers as `ttyAMA0`, and `hci0` hangs off `serial0-0`, the serdev child of that same controller. They are the same port. So the console the module places on `ttyAMA0` and the Bluetooth controller are contending for one UART.

Worth noting that with serdev owning the port there is no `/dev/ttyAMA0` at all:

```
$ ls /dev/ttyAMA*
ls: cannot access '/dev/ttyAMA*': No such file or directory
```

### Observed

On a Raspberry Pi 3B built from `sd-image-aarch64`, `hardware.bluetooth.enable = true` alone does not produce a usable controller. Removing only `console=ttyAMA0,115200n8` from `boot.kernelParams`, changing nothing else, is what makes Bluetooth work — after that `hci0` appears on the serdev path above and the controller reports its address and chip id.

All of the command output quoted above is from a system with that one console parameter removed, i.e. the working state.

### Inferred, not directly captured

I did not capture the failing-state logs, and the journal no longer retains the early-boot entries from the affected boots. So the following is deduced from the evidence above plus the fix, not proven by a log:

> a kernel console attached to `ttyAMA0` holds the PL011, so the serdev child cannot claim it and `hci_uart_bcm` never binds, leaving no controller.

What was observed at the time was that the controller never took an address. If maintainers want the failing side confirmed, I can boot with the console parameter restored and persistent journaling in place.

### Expected behavior

An image module whose entire firmware payload is Raspberry Pi should not, by default, put a kernel console on the UART those boards use for Bluetooth. Enabling `hardware.bluetooth.enable` on a stock `sd-image-aarch64` system should yield a working controller.

### Possible fixes

- **Drop `console=ttyAMA0,115200n8` from this module.** Per the module's own comment the entry exists for QEMU `-machine virt`, which is not what this module builds firmware for.
- **Move the non-Pi console entries out** into whatever profile actually targets QEMU or Tegra, leaving this module with the consoles that make sense on a Pi.

I have tested neither of these upstream, only the local workaround below.

### Workaround

Override the console list, dropping only the `ttyAMA0` entry. `boot.kernelParams` is a list, so this restates the other parameters in force on this system:

```nix
boot.kernelParams = lib.mkForce [
  "console=ttyS0,115200n8"
  "console=tty0"
  "root=fstab"
  "loglevel=7"
  "lsm=landlock,yama,bpf"
];
```

### Related

#123725 reports the same symptom on a Pi 4 and is still open. It describes a different configuration — `nixos-hardware`'s `raspberry-pi/4` with a hand-written `btattach` unit rather than `sd-image-aarch64` with `hardware.bluetooth.enable` — but a console holding the PL011 would break that too, since `btattach -B /dev/ttyAMA0` needs the same port. This may be the root cause there.

### Metadata

`nixos-26.05`, nixpkgs `c25784012c9982bca5b3e0de87e90bbdac8927d3`, kernel 6.18.49, aarch64-linux, Raspberry Pi 3B.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562651
