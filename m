From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 13 Jan 2026 10:35:35 +0000
Message-ID: <443520.c3743567698@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3743567698
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same setup, except different device tree.

Some debug info which is potentially useful
```
[grimm@nixos:~]$ lsusb
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 001 Device 002: ID 1a40:0101 Terminus Technology Inc. Hub
Bus 001 Device 003: ID 046a:0011 CHERRY G83 (RS 6000) Keyboard
Bus 001 Device 004: ID a69c:8d80 aicsemi AIC Wlan
Bus 002 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 002 Device 002: ID 0781:5581 SanDisk Corp. Ultra
Bus 003 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
Bus 004 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 005 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 006 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 007 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub

[grimm@nixos:~]$ sudo lsmod | grep aic
aic_btusb              69632  0
bluetooth             823296  1 aic_btusb
aic8800_fdrv          724992  0
aic_load_fw           122880  1 aic8800_fdrv
cfg80211             1122304  1 aic8800_fdrv

[grimm@nixos:~]$ ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute
       valid_lft forever preferred_lft forever
2: end0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc mq state DOWN group default qlen 1000
    link/ether 26:f8:c8:93:c9:eb brd ff:ff:ff:ff:ff:ff

[grimm@nixos:~]$ sudo dmesg | grep aic
[   67.433261] aic_load_fw: loading out-of-tree module taints kernel.
[   67.434245] aic_bluetooth_mod_init
[   67.438152] aic_load_firmware :firmware path = /lib/firmware/aic8800_fw/USB/aic8800D80/fw_patch_table_8800d80_u02.bin
[   67.438162] aic_load_firmware: fw_patch_table_8800d80_u02.bin file failed to open
[   67.438173] aicbt_patch_table_alloc fail
[   67.438175] aicwf_bus_deinit
[   67.941792] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.945540] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.949278] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.953042] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.956774] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.960536] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.964266] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.967409] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.971197] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.974897] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.978649] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.982388] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.986137] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.989877] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.993626] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   67.997380] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   68.001138] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   68.004881] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   68.008621] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   68.012258] usb_err:<aicwf_usb_rx_submit_all_urb,234>: bus is not up=0
[   68.013534] exit aicwf_bus_deinit
[   68.013717] usb_err:<aicwf_usb_probe,1788>: failed with errno 0
[   68.014933] usbcore: registered new interface driver aic_load_fw
[   71.500341] usbcore: registered new interface driver aic8800_fdrv
[   71.703311] aic_btusb: AICBT_RELEASE_NAME: 202012_ANDROID
[   71.703318] aic_btusb: AicSemi Bluetooth USB driver module init, version 2.1.0
[   71.703321] aic_btusb: RELEASE DATE: 2023_1211_1958
[   71.703375] usbcore: registered new interface driver aic_btusb

[grimm@nixos:~]$
```
