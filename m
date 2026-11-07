From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: bluetooth unusable
Date: Sat, 07 Nov 2026 17:15:14 +0000
Message-ID: <584582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584582
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I have the COSMIC desktop setup.

When i enable bluetooth, it gets disabled 4 seconds later with many errors in system journal.

### Steps to reproduce

1. Enable Bluetooth (in Panel or settings)

### Minimal reproducer

```nix
  # Enable the COSMIC desktop environment
  services.desktopManager.cosmic.enable = true;

  # Enable the COSMIC login manager
  services.displayManager.cosmic-greeter.enable = true;
```

### Expected behaviour

Being able to use bluetooth and connect to headphones or controller.

### Screenshots

_No response_

### Relevant log output

```console
Nov 07 18:06:23 workstation bluetoothd[905]: Failed to set mode: Authentication Failed (0x05)
Nov 07 18:06:23 workstation kernel: Bluetooth: hci3: Opcode 0x0c3a failed: -110
Nov 07 18:06:23 workstation kernel: Bluetooth: hci3: command 0x0c3a tx timeout
Nov 07 18:06:23 workstation kernel: Bluetooth: hci3: Resetting usb device.
Nov 07 18:06:23 workstation kernel: Bluetooth: hci3: urb 000000007c8f3ee1 failed to resubmit (2)
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/ldac
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:06:23 workstation bluetoothd[905]: Endpoint unregistered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 07 18:06:23 workstation systemd[1]: Starting Load/Save RF Kill Switch Status...
Nov 07 18:06:23 workstation dbus-broker[901]: A security policy denied :1.12 to send method call /midi/profile:org.bluez.GattProfile1.Release to :1.71.
Nov 07 18:06:23 workstation bluetoothd[905]: Battery Provider Manager destroyed
Nov 07 18:06:23 workstation systemd[1]: Started Load/Save RF Kill Switch Status.
Nov 07 18:06:23 workstation systemd[1561]: Stopped target Bluetooth.
Nov 07 18:06:23 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 07 18:06:23 workstation kernel: usb 1-7: reset full-speed USB device number 9 using xhci_hcd
Nov 07 18:06:23 workstation systemd[1561]: Reached target Bluetooth.
Nov 07 18:06:23 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:06:25 workstation kernel: Bluetooth: hci0: RTL: Failed to generate devcoredump
Nov 07 18:06:25 workstation kernel: Bluetooth: hci0: command 0xfc61 tx timeout
Nov 07 18:06:25 workstation kernel: Bluetooth: hci0: RTL: Failed to generate devcoredump
Nov 07 18:06:25 workstation kernel: Bluetooth: hci0: Resetting usb device.
Nov 07 18:06:25 workstation kernel: Bluetooth: hci0: RTL: RTL: Read reg16 failed (-110)
Nov 07 18:06:25 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 07 18:06:25 workstation systemd[1561]: Stopped target Bluetooth.
Nov 07 18:06:25 workstation kernel: usb 1-7: reset full-speed USB device number 9 using xhci_hcd
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: examining hci_ver=0a hci_rev=dfc6 lmp_ver=0a lmp_subver=d922
Nov 07 18:06:26 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:06:26 workstation systemd[1561]: Reached target Bluetooth.
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: examining hci_ver=0a hci_rev=000b lmp_ver=0a lmp_subver=8761
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: rom_version status=0 version=1
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: btrtl_initialize: key id 0
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: loading rtl_bt/rtl8761bu_fw.bin
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: loading rtl_bt/rtl8761bu_config.bin
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: cfg_sz 6, total sz 30210
Nov 07 18:06:26 workstation kernel: Bluetooth: hci0: RTL: fw version 0xdfc6d922
Nov 07 18:06:26 workstation kernel: Bluetooth: MGMT ver 1.23
Nov 07 18:06:26 workstation bluetoothd[905]: Battery Provider Manager created
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/ldac
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:06:26 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_05_duplex
```

On NixOS 26.05 with COSMIC 1.2.0:

```
Nov 07 18:28:16 workstation bluetoothd[921]: Failed to set mode: Authentication Failed (0x05)
Nov 07 18:28:16 workstation kernel: Bluetooth: hci1: command 0x0c3a tx timeout
Nov 07 18:28:16 workstation kernel: Bluetooth: hci1: Resetting usb device.
Nov 07 18:28:16 workstation kernel: Bluetooth: hci1: Opcode 0x0c3a failed: -110
Nov 07 18:28:16 workstation kernel: Bluetooth: hci1: urb 0000000051a5ef1c failed to resubmit (2)
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:28:16 workstation bluetoothd[921]: Endpoint unregistered: sender=:1.67 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 07 18:28:16 workstation systemd[1]: Starting Load/Save RF Kill Switch Status...
Nov 07 18:28:16 workstation dbus-broker[917]: A security policy denied :1.7 to send method call /midi/profile:org.bluez.GattProfile1.Release to :1.68.
Nov 07 18:28:16 workstation bluetoothd[921]: Battery Provider Manager destroyed
Nov 07 18:28:16 workstation systemd[1]: Started Load/Save RF Kill Switch Status.
Nov 07 18:28:16 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 07 18:28:16 workstation systemd[1454]: Stopped target Bluetooth.
Nov 07 18:28:16 workstation kernel: usb 1-7: reset full-speed USB device number 9 using xhci_hcd
Nov 07 18:28:17 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:28:17 workstation systemd[1454]: Reached target Bluetooth.
Nov 07 18:28:18 workstation kernel: Bluetooth: hci2: RTL: Failed to generate devcoredump
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: command 0xfc61 tx timeout
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: Failed to generate devcoredump
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: Resetting usb device.
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: RTL: Read reg16 failed (-110)
Nov 07 18:28:19 workstation systemd[1454]: Stopped target Bluetooth.
Nov 07 18:28:19 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 07 18:28:19 workstation kernel: usb 1-7: reset full-speed USB device number 9 using xhci_hcd
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: examining hci_ver=0a hci_rev=dfc6 lmp_ver=0a lmp_subver=d922
Nov 07 18:28:19 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:28:19 workstation systemd[1454]: Reached target Bluetooth.
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: examining hci_ver=0a hci_rev=000b lmp_ver=0a lmp_subver=8761
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: rom_version status=0 version=1
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: btrtl_initialize: key id 0
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: loading rtl_bt/rtl8761bu_fw.bin
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: loading rtl_bt/rtl8761bu_config.bin
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: cfg_sz 6, total sz 30210
Nov 07 18:28:19 workstation kernel: Bluetooth: hci2: RTL: fw version 0xdfc6d922
Nov 07 18:28:19 workstation kernel: Bluetooth: MGMT ver 1.23
Nov 07 18:28:19 workstation bluetoothd[921]: Battery Provider Manager created
Nov 07 18:28:19 workstation bluetoothd[921]: Failed to set default system config for hci2
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:28:19 workstation bluetoothd[921]: Endpoint registered: sender=:1.67 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 07 18:28:24 workstation systemd[1]: systemd-rfkill.service: Deactivated successfully.
```

### Additional context

It was working with Pantheon Desktop on 26.05, but also not reliable. Bluetooth was often disabled after reboot and devices did not connect automatically.

Not sure if this is caused by the desktop or broken on NixOS unstable for everyone. The errors come from the kernel.

Hardware:

LogiLink Bluetooth 5.3 USB
Bus 001 Device 009: ID 0bda:a729 Realtek Semiconductor Corp. Bluetooth 5.3 Radio

Log when attaching:

```
Nov 07 18:19:14 workstation kernel: usb 1-7: new full-speed USB device number 11 using xhci_hcd
Nov 07 18:19:14 workstation kernel: usb 1-7: New USB device found, idVendor=0bda, idProduct=a729, bcdDevice= 2.00
Nov 07 18:19:14 workstation kernel: usb 1-7: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Nov 07 18:19:14 workstation kernel: usb 1-7: Product: Bluetooth 5.3 Radio
Nov 07 18:19:14 workstation kernel: usb 1-7: Manufacturer: Realtek
Nov 07 18:19:14 workstation kernel: usb 1-7: SerialNumber: *****
Nov 07 18:19:14 workstation kernel: Bluetooth: hci0: RTL: examining hci_ver=0a hci_rev=000b lmp_ver=0a lmp_subver=8761
Nov 07 18:19:14 workstation systemd[1]: Starting Load/Save RF Kill Switch Status...
Nov 07 18:19:14 workstation kernel: Bluetooth: hci0: RTL: rom_version status=0 version=1
Nov 07 18:19:14 workstation kernel: Bluetooth: hci0: RTL: btrtl_initialize: key id 0
Nov 07 18:19:14 workstation kernel: Bluetooth: hci0: RTL: loading rtl_bt/rtl8761bu_fw.bin
Nov 07 18:19:14 workstation kernel: Bluetooth: hci0: RTL: loading rtl_bt/rtl8761bu_config.bin
Nov 07 18:19:14 workstation kernel: Bluetooth: hci0: RTL: cfg_sz 6, total sz 30210
Nov 07 18:19:14 workstation systemd[1]: Started Load/Save RF Kill Switch Status.
Nov 07 18:19:14 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:19:14 workstation systemd[1561]: Reached target Bluetooth.
Nov 07 18:19:14 workstation kernel: Bluetooth: hci0: RTL: fw version 0xdfc6d922
Nov 07 18:19:14 workstation bluetoothd[905]: Battery Provider Manager created
Nov 07 18:19:14 workstation kernel: Bluetooth: MGMT ver 1.23
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/ldac
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:19:14 workstation bluetoothd[905]: Endpoint registered: sender=:1.70 path=/MediaEndpoint/A2DPSource/opus_05_duplex
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11pre1108983.f9a75f41be3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m2i16ydi97fw2dz3jhkjjmgs8bfjs3hm-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584582
