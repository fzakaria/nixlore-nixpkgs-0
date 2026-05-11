From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: Runtime D3 power management not working
Date: Mon, 11 May 2026 14:47:36 +0000
Message-ID: <518773.c4421785160@nixpkgs.nixlore.dev>
In-Reply-To: <518773@nixpkgs.nixlore.dev>
References: <518773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518773#issuecomment-4421785160
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the stable driver (595.71.05). And ArchLinux is using the same version. Just to confirm that the issue isn't with the specific driver version, I also tried legacy_535 (535.288.01) and legacy_470 (470.256.02), both with the same results.

Running the `udevadm` command gives me the output (truncated to the relevant parts)
```
Processing udev rules (verbose logs can be shown by -v/--verbose)...
0000:01:00.0: /nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/lib/udev/rules.d/50-udev-default.rules:21 IMPORT{builtin}="hwdb --subsystem=$env{SUBSYSTEM}": Importing properties from results of builtin command "hwdb --subsystem=pci".
0000:01:00.0: hwdb modalias key: "pci:v000010DEd000025A0sv00001D05sd00001173bc03sc02i00"
0000:01:00.0: /nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/lib/udev/rules.d/50-udev-default.rules:30 IMPORT{builtin}="path_id": Importing properties from results of builtin command "path_id".
0000:01:00.0: /etc/udev/rules.d/99-local.rules:21 ATTR{power/control}="auto": Running in test mode, skipping writing "auto" to sysfs attribute "power/control".
Processing udev rules done.


Unloaded hardware database.
Unloaded kernel module index.
Unloaded link configuration context.
Device path:
  /devices/pci0000:00/0000:00:01.0/0000:01:00.0
Device name:
  0000:01:00.0
Device number:
  0
Device ID:
  +pci:0000:01:00.0
Subsystem:
  pci
Device driver:
  nvidia
Written sysfs attributes:
  power/control : auto
Properties:
  ACTION=bind
  DEVPATH=/devices/pci0000:00/0000:00:01.0/0000:01:00.0
  DRIVER=nvidia
  ID_MODEL_FROM_DATABASE=GA107M [GeForce RTX 3050 Ti Mobile]
  ID_PATH=pci-0000:01:00.0
  ID_PATH_TAG=pci-0000_01_00_0
  ID_PCI_CLASS_FROM_DATABASE=Display controller
  ID_PCI_SUBCLASS_FROM_DATABASE=3D controller
  ID_VENDOR_FROM_DATABASE=NVIDIA Corporation
  MODALIAS=pci:v000010DEd000025A0sv00001D05sd00001173bc03sc02i00
  PATH=/nix/store/ihps6rrkysjc3qmamgsm5yipsdd0bl4a-udev-path/bin:/nix/store/ihps6rrkysjc3qmamgsm5yipsdd0bl4a-udev-path/sbin
  PCI_CLASS=30200
  PCI_ID=10DE:25A0
  PCI_SLOT_NAME=0000:01:00.0
  PCI_SUBSYS_ID=1D05:1173
  SUBSYSTEM=pci
  UDEV_DATABASE_VERSION=1
  USEC_INITIALIZED=5482314
```
So it seems the udev rules themselves are correct. But the `power/control` attribute is still not set correctly on my system for some reason.
