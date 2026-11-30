From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth unusable
Date: Mon, 30 Nov 2026 10:43:17 +0000
Message-ID: <584582.c7275985877@nixpkgs.nixlore.dev>
In-Reply-To: <584582@nixpkgs.nixlore.dev>
References: <584582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584582#issuecomment-7275985877
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i opened the bluetooth settings in GNOME 50, it went off like it crashed and then started again. I was able to connect new bluetooth headphones, but they where not automatically connected. So it does not seem to make a difference.

```
[root@workstation:~]# journalctl -f
Nov 30 11:37:34 workstation speech-dispatcher[6295]: [Mon Nov 30 11:37:34 2026 : 662566] speechd: Speech Dispatcher 0.12.1 starting
Nov 30 11:37:37 workstation rtkit-daemon[1609]: Successfully made thread 7277 of process 5872 owned by '1000' RT at priority 10.
Nov 30 11:37:37 workstation rtkit-daemon[1609]: Successfully made thread 7312 of process 5865 owned by '1000' RT at priority 10.
Nov 30 11:37:37 workstation rtkit-daemon[1609]: Successfully made thread 7319 of process 5869 owned by '1000' RT at priority 10.
Nov 30 11:37:38 workstation rtkit-daemon[1609]: Successfully made thread 7342 of process 5864 owned by '1000' RT at priority 10.
Nov 30 11:37:39 workstation rtkit-daemon[1609]: Successfully made thread 7442 of process 5717 owned by '1000' RT at priority 10.
Nov 30 11:37:39 workstation rtkit-daemon[1609]: Successfully made thread 7462 of process 5748 owned by '1000' RT at priority 10.
Nov 30 11:37:40 workstation rtkit-daemon[1609]: Successfully made thread 7482 of process 5555 owned by '1000' RT at priority 10.
Nov 30 11:37:41 workstation rtkit-daemon[1609]: Successfully made thread 7537 of process 5649 owned by '1000' RT at priority 10.
Nov 30 11:37:53 workstation systemd[1]: systemd-timedated.service: Deactivated successfully.
Nov 30 11:38:49 workstation systemd[2106]: Started Application launched by gnome-shell.
Nov 30 11:38:49 workstation gnome-control-center[8527]: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
Nov 30 11:38:49 workstation gnome-control-center[8527]: The resource style-dark.css is deprecated and shouldn't be used anymore. Use style.css with media queries instead.
Nov 30 11:38:49 workstation gnome-control-center[8527]: The resource style-hc.css is deprecated and shouldn't be used anymore. Use style.css with media queries instead.
Nov 30 11:38:50 workstation systemd[2106]: Starting Bluetooth OBEX service...
Nov 30 11:38:50 workstation obexd[8578]: OBEX daemon 5.86
Nov 30 11:38:50 workstation systemd[2106]: Started Bluetooth OBEX service.
Nov 30 11:38:52 workstation bluetoothd[909]: Failed to set mode: Authentication Failed (0x05)
Nov 30 11:38:52 workstation kernel: Bluetooth: hci1: command 0x0c3a tx timeout
Nov 30 11:38:52 workstation kernel: Bluetooth: hci1: Resetting usb device.
Nov 30 11:38:52 workstation kernel: Bluetooth: hci1: Opcode 0x0c3a failed: -110
Nov 30 11:38:52 workstation kernel: Bluetooth: hci1: urb 000000008417b854 failed to resubmit (2)
Nov 30 11:38:52 workstation bluetoothd[909]: Wrong size of start discovery return parameters
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/ldac
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aac
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aac
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_g
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_g
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/sbc
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/sbc
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 30 11:38:52 workstation bluetoothd[909]: Endpoint unregistered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 30 11:38:52 workstation systemd[1]: Starting Load/Save RF Kill Switch Status...
Nov 30 11:38:52 workstation dbus-broker[905]: A security policy denied :1.8 to send method call /midi/profile:org.bluez.GattProfile1.Release to :1.101.
Nov 30 11:38:52 workstation bluetoothd[909]: Battery Provider Manager destroyed
Nov 30 11:38:52 workstation systemd[1]: Started Load/Save RF Kill Switch Status.
Nov 30 11:38:52 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 30 11:38:52 workstation kernel: usb 1-8: reset full-speed USB device number 10 using xhci_hcd
Nov 30 11:38:52 workstation systemd[1]: Reached target Bluetooth Support.
Nov 30 11:38:52 workstation systemd[2106]: Reached target Bluetooth.
Nov 30 11:38:54 workstation kernel: Bluetooth: hci0: RTL: Failed to generate devcoredump
Nov 30 11:38:54 workstation kernel: Bluetooth: hci0: command 0xfc61 tx timeout
Nov 30 11:38:54 workstation kernel: Bluetooth: hci0: RTL: Failed to generate devcoredump
Nov 30 11:38:54 workstation kernel: Bluetooth: hci0: Resetting usb device.
Nov 30 11:38:54 workstation kernel: Bluetooth: hci0: RTL: RTL: Read reg16 failed (-110)
Nov 30 11:38:54 workstation systemd[1]: Stopped target Bluetooth Support.
Nov 30 11:38:54 workstation systemd[2106]: Stopped target Bluetooth.
Nov 30 11:38:54 workstation kernel: usb 1-8: reset full-speed USB device number 10 using xhci_hcd
Nov 30 11:38:54 workstation kernel: Bluetooth: hci0: RTL: examining hci_ver=0a hci_rev=dfc6 lmp_ver=0a lmp_subver=d922
Nov 30 11:38:54 workstation systemd[1]: Reached target Bluetooth Support.
Nov 30 11:38:54 workstation systemd[2106]: Reached target Bluetooth.
Nov 30 11:38:55 workstation kernel: Bluetooth: hci0: RTL: examining hci_ver=0a hci_rev=000b lmp_ver=0a lmp_subver=8761
Nov 30 11:38:55 workstation kernel: Bluetooth: hci0: RTL: rom_version status=0 version=1
Nov 30 11:38:55 workstation kernel: Bluetooth: hci0: RTL: btrtl_initialize: key id 0
Nov 30 11:38:55 workstation kernel: Bluetooth: hci0: RTL: loading rtl_bt/rtl8761bu_fw.bin
Nov 30 11:38:55 workstation kernel: Bluetooth: hci0: RTL: loading rtl_bt/rtl8761bu_config.bin
Nov 30 11:38:55 workstation kernel: Bluetooth: hci0: RTL: cfg_sz 6, total sz 30210
Nov 30 11:38:55 workstation kernel: Bluetooth: hci0: RTL: fw version 0xdfc6d922
Nov 30 11:38:55 workstation bluetoothd[909]: Battery Provider Manager created
Nov 30 11:38:55 workstation kernel: Bluetooth: MGMT ver 1.23
Nov 30 11:38:55 workstation bluetoothd[909]: Failed to set default system config for hci0
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/ldac
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx_hd
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_hd
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aptx
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/aac
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aac
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_g
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_g
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/sbc
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/sbc
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/faststream_duplex
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Nov 30 11:38:55 workstation bluetoothd[909]: Endpoint registered: sender=:1.100 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Nov 30 11:38:59 workstation systemd[1]: systemd-rfkill.service: Deactivated successfully.
Nov 30 11:39:30 workstation kernel: input: WH-1000XM6 (AVRCP) as /devices/virtual/input/input33
Nov 30 11:39:30 workstation systemd-logind[965]: Watching system buttons on /dev/input/event27 (WH-1000XM6 (AVRCP))
Nov 30 11:39:30 workstation bluetoothd[909]: profiles/input/device.c:hidp_add_connection() Rejected connection from !bonded device /org/bluez/hci0/dev_58_18_62_D4_BE_59
Nov 30 11:39:30 workstation bluetoothd[909]: /org/bluez/hci0/dev_58_18_62_D4_BE_59/sep3/fd0: fd(41) ready
Nov 30 11:39:43 workstation kernel: usb 1-1: current rate 16000 is different from the runtime rate 32000
Nov 30 11:39:56 workstation systemd[2106]: app-gnome-gnome\x2dbluetooth\x2dpanel-8527.scope: Consumed 5.258s CPU time over 1min 7.395s wall clock time, 78.3M memory peak.
```
