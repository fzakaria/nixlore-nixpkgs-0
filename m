From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-tool: Optionally build with NVIDIA support
Date: Wed, 21 Jan 2026 16:28:43 +0000
Message-ID: <482341.c3779416416@nixpkgs.nixlore.dev>
In-Reply-To: <482341@nixpkgs.nixlore.dev>
References: <482341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482341#issuecomment-3779416416
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did it similarly to other packages that depend on libnmi.

Now `--versions` shows the GPU VBIOS version and `--nvidia` shows some extra GPU information:

```
> ./result/bin/framework_tool --versions
Tool Version:     0.5.0
OS Version:       Linux 6.18.4 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jan  8 09:17:22 UTC 2026 x86_64
Mainboard Hardware
  Type:           Laptop 16 (AMD Ryzen AI 300 Series)
  Revision:       Unknown
UEFI BIOS
  Version:        03.04
  Release Date:   11/06/2025
EC Firmware
  Build version:  tulip-3.0.4-ea09e7a 2025-11-06 10:52:13 lotus@ip-172-26-3-226
  Current image:  RO
PD Controllers
  PD 0:            0.0.22 (MainFw)
  PD 1:            0.0.22 (MainFw)
  PD 2:            0.0.22 (MainFw)
Laptop Webcam Module (2nd Gen)
  Firmware Version: 1.1.1
USB Hub RTL5432
  Firmware Version: 0.0.7
Laptop 16 RGB Macropad
  Firmware Version: 0.3.1
  Location: [X] [ ] [ ]       [ ] [ ]
Laptop 16 Keyboard Module - ANSI
  Firmware Version: 0.3.1
  Location: [ ] [ ] [X]       [ ] [ ]
Touchpad
  Firmware Version: v0905
NVMe Device: /dev/nvme0
 Model Number:     WD PC SN8000S SDEPNRG-2T00
 Firmware Version: 63110000
NVMe Device: /dev/nvme1
 Model Number:     Micron_2400_MTFDKBK512QFM
 Firmware Version: V3MA002
NVIDIA GPU
  Name:           NVIDIA GeForce RTX 5070 Laptop GPU
  VBIOS Version:  98.06.3E.00.0A
```

```
> sudo ./result/bin/framework_tool --nvidia
NVIDIA GPU
Identification
  Name:              NVIDIA GeForce RTX 5070 Laptop GPU
  Architecture:      Blackwell
  Board ID:          49664
Firmware
  VBIOS Version:     98.06.3E.00.0A
  InfoROM Version:   G005.0000.98.01
PCI
  Bus:               C2
  Device:            00
  Domain:            0000
  Device ID:         2D5810DE
  Subsystem ID:      000EF111
Power
  Performance State: Zero
  Current Usage:     11.73 W
  Default Limit:     100.00 W
  Min Limit:         5.00 W
  Max Limit:         100.00 W
  Total Energy:      13767.70 J
Thermal
  GPU Temperature:   31C
  Number of Fans:    0
Throttle Reasons
  Software Power Cap
Utilization
  GPU:               2%
  Memory:            0%
Memory
  Total:             7.96 GB
  Used:              0.01 GB
  Free:              7.51 GB
Display
  Active:            No
  Connected:         No
```
