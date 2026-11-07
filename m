From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth unusable
Date: Sat, 07 Nov 2026 17:38:58 +0000
Message-ID: <584582.c6710783522@nixpkgs.nixlore.dev>
In-Reply-To: <584582@nixpkgs.nixlore.dev>
References: <584582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584582#issuecomment-6710783522
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 26.05 with GNOME (same install, different configuration), Bluetooth also gets disabled when i enable it and it goes on and off like 3 times, but then stays on. Then i'm able to pair and connect my headphones.

System journal:
```
Nov 07 18:33:55 workstation systemd[1779]: Starting User preferences database...
Nov 07 18:33:55 workstation systemd[1779]: Starting Bluetooth OBEX service...
Nov 07 18:33:55 workstation obexd[2798]: OBEX daemon 5.86
Nov 07 18:33:55 workstation systemd[1779]: Started Bluetooth OBEX service.
Nov 07 18:33:55 workstation systemd[1779]: Started User preferences database.
Nov 07 18:33:57 workstation bluetoothd[923]: Failed to set mode: Authentication Failed (0x05)
Nov 07 18:33:57 workstation kernel: Bluetooth: hci1: Opcode 0x0c3a failed: -110
Nov 07 18:33:57 workstation kernel: Bluetooth: hci1: command 0x0c3a tx timeout
Nov 07 18:33:57 workstation kernel: Bluetooth: hci1: Resetting usb device.
Nov 07 18:33:57 workstation kernel: Bluetooth: hci1: urb 00000000e7d3c69b failed to resubmit (2)
Nov 07 18:33:57 workstation bluetoothd[923]: Wrong size of start discovery return parameters
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:33:57 workstation systemd[1]: Starting Load/Save RF Kill Switch Status...
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:33:57 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 07 18:33:57 workstation dbus-broker[919]: A security policy denied :1.8 to send method call /midi/profile:org.bluez.GattProfile1.Release to :1.101.
Nov 07 18:33:57 workstation bluetoothd[923]: Battery Provider Manager destroyed
Nov 07 18:33:57 workstation systemd[1]: Started Load/Save RF Kill Switch Status.
Nov 07 18:33:57 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 07 18:33:58 workstation kernel: usb 1-7: reset full-speed USB device number 9 using xhci_hcd
Nov 07 18:33:58 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:33:58 workstation systemd[1779]: Reached target Bluetooth.
Nov 07 18:33:59 workstation kernel: Bluetooth: hci2: RTL: Failed to generate devcoredump
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: command 0xfc61 tx timeout
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: Failed to generate devcoredump
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: Resetting usb device.
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: RTL: Read reg16 failed (-110)
Nov 07 18:34:00 workstation systemd[1779]: Stopped target Bluetooth.
Nov 07 18:34:00 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 07 18:34:00 workstation kernel: usb 1-7: reset full-speed USB device number 9 using xhci_hcd
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: examining hci_ver=0a hci_rev=dfc6 lmp_ver=0a lmp_subver=d922
Nov 07 18:34:00 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:34:00 workstation systemd[1779]: Reached target Bluetooth.
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: examining hci_ver=0a hci_rev=000b lmp_ver=0a lmp_subver=8761
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: rom_version status=0 version=1
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: btrtl_initialize: key id 0
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: loading rtl_bt/rtl8761bu_fw.bin
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: loading rtl_bt/rtl8761bu_config.bin
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: cfg_sz 6, total sz 30210
Nov 07 18:34:00 workstation kernel: Bluetooth: hci2: RTL: fw version 0xdfc6d922
Nov 07 18:34:00 workstation bluetoothd[923]: Battery Provider Manager created
Nov 07 18:34:00 workstation kernel: Bluetooth: MGMT ver 1.23
Nov 07 18:34:00 workstation bluetoothd[923]: Failed to set default system config for hci2
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:34:00 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 07 18:34:05 workstation systemd[1]: systemd-rfkill.service: Deactivated successfully.
Nov 07 18:34:08 workstation kernel: Bluetooth: hci2: unexpected event 0x03 length: 2 < 11
Nov 07 18:34:13 workstation kernel: Bluetooth: hci2: command 0x2042 tx timeout
Nov 07 18:34:13 workstation kernel: Bluetooth: hci2: Resetting usb device.
Nov 07 18:34:13 workstation kernel: Bluetooth: hci2: Opcode 0x2042 failed: -110
Nov 07 18:34:13 workstation kernel: Bluetooth: hci2: Unable to disable scanning: -110
Nov 07 18:34:13 workstation kernel: Bluetooth: hci2: urb 0000000080b35b2b failed to resubmit (2)
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:34:13 workstation bluetoothd[923]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 07 18:34:13 workstation systemd[1]: Starting Load/Save RF Kill Switch Status...
Nov 07 18:34:13 workstation dbus-broker[919]: A security policy denied :1.8 to send method call /midi/profile:org.bluez.GattProfile1.Release to :1.101.
Nov 07 18:34:13 workstation bluetoothd[923]: Battery Provider Manager destroyed
Nov 07 18:34:13 workstation systemd[1]: Started Load/Save RF Kill Switch Status.
Nov 07 18:34:13 workstation systemd[1779]: Stopped target Bluetooth.
Nov 07 18:34:13 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 07 18:34:13 workstation kernel: usb 1-7: reset full-speed USB device number 9 using xhci_hcd
Nov 07 18:34:13 workstation kernel: Bluetooth: hci3: RTL: examining hci_ver=0a hci_rev=dfc6 lmp_ver=0a lmp_subver=d922
Nov 07 18:34:13 workstation systemd[1]: Reached target Bluetooth Support.
Nov 07 18:34:13 workstation systemd[1779]: Reached target Bluetooth.
Nov 07 18:34:13 workstation kernel: Bluetooth: hci3: RTL: examining hci_ver=0a hci_rev=000b lmp_ver=0a lmp_subver=8761
Nov 07 18:34:13 workstation kernel: Bluetooth: hci3: RTL: rom_version status=0 version=1
Nov 07 18:34:13 workstation kernel: Bluetooth: hci3: RTL: btrtl_initialize: key id 0
Nov 07 18:34:13 workstation kernel: Bluetooth: hci3: RTL: loading rtl_bt/rtl8761bu_fw.bin
Nov 07 18:34:13 workstation kernel: Bluetooth: hci3: RTL: loading rtl_bt/rtl8761bu_config.bin
Nov 07 18:34:13 workstation kernel: Bluetooth: hci3: RTL: cfg_sz 6, total sz 30210
Nov 07 18:34:14 workstation kernel: Bluetooth: hci3: RTL: fw version 0xdfc6d922
Nov 07 18:34:14 workstation bluetoothd[923]: Battery Provider Manager created
Nov 07 18:34:14 workstation kernel: Bluetooth: MGMT ver 1.23
Nov 07 18:34:14 workstation bluetoothd[923]: Failed to set default system config for hci3
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/ldac
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aac
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aac
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_g
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_g
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/sbc
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/sbc
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 07 18:34:14 workstation bluetoothd[923]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 07 18:34:18 workstation systemd[1]: systemd-rfkill.service: Deactivated successfully.
```
I still have the same issue when i boot into COSMIC after pairing the headphones successfully. So that's not the issue here.
