From: "soyachin" <soyachin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_6_12: Bluetooth regression on MediaTek MT7921 (IMC Networks 13d3:3563) in kernel 6.12.90
Date: Wed, 27 May 2026 22:44:59 +0000
Message-ID: <525054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525054
X-GitHub-Login: soyachin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug


Bluetooth stopped working after `linuxPackages_6_12` was updated to kernel `6.12.90` in nixpkgs. It worked correctly on `6.12.87`.

The adapter is detected but fails to initialize with:
```
Bluetooth: hci0: Failed to send wmt func ctrl (-22)
Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but not supported.
```

As a result, `bluetoothctl show` reports "No default controller available" and blueman cannot find the adapter.

## Hardware

- **Adapter**: IMC Networks Wireless_Device (`13d3:3563`) — MediaTek MT7921 chipset
- **Driver**: `btusb` / `btmtk`
- **Firmware**: `BT_RAM_CODE_MT7961_1_2_hdr.bin` (present in `linux-firmware`)

```
$ lsusb | grep -i bluetooth
Bus 003 Device 003: ID 13d3:3563 IMC Networks Wireless_Device
```


## Workaround

Pin `boot.kernelPackages` to `linuxPackages_6_12` from nixpkgs commit `d7a713c` (which provides `6.12.87`):

```nix
nixpkgs-kernel.url = "github:NixOS/nixpkgs/d7a713c";
boot.kernelPackages = inputs.nixpkgs-kernel.legacyPackages.x86_64-linux.linuxPackages_6_12;
```



### Steps to reproduce

1. Run NixOS with `linuxPackages_6_12` on nixpkgs `25.11` (commit `b77b3de` or later)
2. Boot into kernel `6.12.90`
3. Run `bluetoothctl show` → "No default controller available"
4. Run `sudo dmesg | grep -i bluetooth` → see `Failed to send wmt func ctrl (-22)`


### Expected behaviour

Bluetooth adapter initializes correctly, as it did on kernel `6.12.87`.


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This appears to be a regression in the `btmtk` driver.  The firmware file is present and was not the cause. Downgrading the kernel restores functionality immediately.

Verified working: kernel `6.12.87` (nixpkgs commit `d7a713c`)
Verified broken: kernel `6.12.90` (nixpkgs commit `b77b3de`)

Disclosure: This issue report was drafted with assistance from Claude (Anthropic, claude-sonnet-4-6). The technical details, commands, and conclusions were verified manually on my system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.20260522.b77b3de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/whpmnfw6wj42iy2r38i53kfiqd84mfw7-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525054
