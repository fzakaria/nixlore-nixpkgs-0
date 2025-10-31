From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Fri, 31 Oct 2025 17:30:55 +0000
Message-ID: <439700.c3474124536@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3474124536
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose is to migrate boot.loader.systemd-boot.installDeviceTree to more generic option, the option boot.loader.loadDeviceTree instruct downstream bootloader to manually load the specified dtb file. Then downstream bootloader module implement it rather than set they prefered default. In fact, i would prefer to make boot.loader.loadDeviceTree an internal option that equals to `with config.hardware.deviceTree; enable && name != null`.

To be specific:
1. If hardware.deviceTree.name !=null and hardware.deviceTree.enabled = true. The user prefer to use fdtfile ${config.hardware.deviceTree.name} in their extlinux.conf file. generic-extlinux-compatible module should not modify the value boot.loader.loadDeviceTree.
2. If  hardware.deviceTree.name=null and hardware.deviceTree.enabled = true. Then use fdtdir in extlinux.conf
3. If hardware.deviceTree.enabled = true but bootloader does not support loading deviceTree , then just warn user rather than introduce extra options to module system.
