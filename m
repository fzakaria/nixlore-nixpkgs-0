From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hardware.facter.detected.bluetooth: bluetooth detection doesn't support USB hardware
Date: Thu, 30 Apr 2026 06:49:18 +0000
Message-ID: <514966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514966
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Facter detection looks for contents in `config.hardware.facter.report.hardware.bluetooth`.

For some laptops, bluetooth hardware is an internal USB module but doesn't appears in facter's JSON `hardware.bluetooth`.
In this case, the detection should also check for `btusb` driver in `config.hardware.facter.report.hardware.usb`:
```nix
      bluetooth_hardware = 0 < builtins.length (config.hardware.facter.report.hardware.bluetooth or [ ]);

      bluetooth_usb = lib.any (
        {
          driver ? null,
          driver_module ? null,
          ...
        }:
        driver == "btusb" || driver_module == "btusb"
      ) (config.hardware.facter.report.hardware.usb or [ ]);

      bluetooth_detected = bluetooth_hardware || bluetooth_usb;
```
### Steps to reproduce

Use this facter json:
```json
{
  "hardware": {
    "usb": [
      {
        "index": 29,
        "attached_to": 34,
        "class_list": [
          "usb",
          "unknown"
        ],
        "bus_type": {
          "hex": "0086",
          "name": "USB",
          "value": 134
        },
        "slot": {
          "bus": 0,
          "number": 0
        },
        "base_class": {
          "hex": "0000",
          "name": "Unclassified device",
          "value": 0
        },
        "sub_class": {
          "hex": "0000",
          "name": "Unclassified device",
          "value": 0
        },
        "vendor": {
          "hex": "0a5c",
          "name": "Broadcom Corp",
          "value": 2652
        },
        "device": {
          "hex": "216c",
          "name": "BCM43142A0",
          "value": 8556
        },
        "revision": {
          "hex": "0000",
          "name": "1.12",
          "value": 0
        },
        "serial": "7429AFFE2B38",
        "model": "Broadcom BCM43142A0",
        "sysfs_id": "/devices/pci0000:00/0000:00:1d.3/usb4/4-2/4-2:1.0",
        "sysfs_bus_id": "4-2:1.0",
        "resources": [
          {
            "type": "baud",
            "speed": 12000000,
            "bits": 0,
            "stop_bits": 0,
            "parity": 0,
            "handshake": 0
          }
        ],
        "detail": {
          "device_class": {
            "hex": "00ff",
            "name": "vendor_spec",
            "value": 255
          },
          "device_subclass": {
            "hex": "0001",
            "name": "audio",
            "value": 1
          },
          "device_protocol": 1,
          "interface_class": {
            "hex": "00ff",
            "name": "vendor_spec",
            "value": 255
          },
          "interface_subclass": {
            "hex": "0001",
            "name": "audio",
            "value": 1
          },
          "interface_protocol": 1,
          "interface_number": 0,
          "interface_alternate_setting": 0
        },
        "hotplug": "usb",
        "driver": "btusb",
        "driver_module": "btusb",
        "drivers": [
          "btusb"
        ],
        "driver_modules": [
          "btusb"
        ],
        "module_alias": "usb:v0A5Cp216Cd0112dcFFdsc01dp01icFFisc01ip01in00"
      }
    ]
  }
}
```
### Expected behaviour

`btusb` module presence in usb hardware should enable bluetooth hardware support.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

My hardware is an old USB hardware (Broadcom BCM43142A0) requiring a proprietary driver. But the issue might be relevant for other Bluetooth USB controllers.

### System metadata

Hardware not available at the time of writing

### Notify maintainers

@Mic92

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514966
