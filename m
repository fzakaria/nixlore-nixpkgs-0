From: "jack-kelly" <jack-kelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run killpower driver as root
Date: Mon, 24 Aug 2026 13:48:52 +0000
Message-ID: <552701.c5396147943@nixpkgs.nixlore.dev>
In-Reply-To: <552701@nixpkgs.nixlore.dev>
References: <552701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552701#issuecomment-5396147943
X-GitHub-Login: jack-kelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked my system and I do have the udev rules:

```
samsara nix-config 🥋 nwkp | (empty) (no description set)
❯ head /etc/udev/rules.d/62-nut-usbups.rules
# This file is generated and installed by the Network UPS Tools package.

ACTION=="remove", GOTO="nut-usbups_rules_end"
SUBSYSTEM=="usb_device", GOTO="nut-usbups_rules_real"
SUBSYSTEM=="usb", GOTO="nut-usbups_rules_real"
GOTO="nut-usbups_rules_end"

LABEL="nut-usbups_rules_real"
#  SNR-UPS-LID-XXXX UPSes  - blazer_usb nutdrv_atcl_usb nutdrv_qx
ATTR{idVendor}=="0001", ATTR{idProduct}=="0000", MODE="664", GROUP="nutmon"
```

Just to be overly pedantic I checked that it processes the rules with my UPS:

```
samsara nix-config 🥋 nwkp | (empty) (no description set)
❯ lsusb | grep Cyber
Bus 007 Device 009: ID 0764:0601 Cyber Power System, Inc. PR1500LCDRT2U UPS

samsara nix-config 🥋 nwkp | (empty) (no description set)
❯ udevadm info -q path -n /dev/bus/usb/007/009
/devices/pci0000:60/0000:60:01.3/0000:61:00.0/0000:62:0c.0/0000:74:00.0/usb7/7-2/7-2.2/7-2.2.1

samsara nix-config 🥋 nwkp | (empty) (no description set)
❯ udevadm test /devices/pci0000:60/0000:60:01.3/0000:61:00.0/0000:62:0c.0/0000:74:00.0/usb7/7-2/7-2.2/7-2.2.1 2>&1 | grep -iE "nut-usbups|GROUP|MODE|nutmon"
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"clock","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"tty","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"dialout","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"kmem","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"input","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"video","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"render","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"sgx","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"audio","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"lp","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"disk","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"cdrom","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"tape","service":"io.systemd.DynamicUser"}}
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"kvm","service":"io.systemd.DynamicUser"}}
Reading rules file: /etc/udev/rules.d/62-nut-usbups.rules
/run/systemd/userdb/io.systemd.DynamicUser: Sending message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"groupName":"nutmon","service":"io.systemd.DynamicUser"}}
Reading rules file: /etc/udev/rules.d/80-libinput-device-groups.rules
7-2.2.1: /nix/store/mc901k2s1n3v1disrj0356l7lwz7l6vg-systemd-261.1/lib/udev/rules.d/50-udev-default.rules:74 MODE="0664": Set mode: 0664
7-2.2.1: /etc/udev/rules.d/62-nut-usbups.rules:152 GROUP="nutmon": Set group ID: 990
7-2.2.1: /etc/udev/rules.d/62-nut-usbups.rules:152 MODE="664": Set mode: 0664
Device node owner group:
  nutmon (gid=990)
  ID_MODEL=CP1500PFCLCDa
  ID_MODEL_ENC=CP1500PFCLCDa
  ID_MODEL_FROM_DATABASE=PR1500LCDRT2U UPS
  ID_MODEL_ID=0601
  ID_USB_MODEL=CP1500PFCLCDa
  ID_USB_MODEL_ENC=CP1500PFCLCDa
  ID_USB_MODEL_ID=0601
```


I wonder if there was USB bus reset/re-enumeration on our controller recreating the device node after `systemd-udevd` has already stopped so it popped back up under `root:root` instead of `root:nutmon`.
