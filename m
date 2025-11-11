From: "emdnaia" <emdnaia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/printing: Cant print any documents because of cfFilterChain: ghostscript (PID XXXXX) exited with no errors
Date: Tue, 11 Nov 2025 03:05:21 +0000
Message-ID: <459513.c3514805213@nixpkgs.nixlore.dev>
In-Reply-To: <459513@nixpkgs.nixlore.dev>
References: <459513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459513#issuecomment-3514805213
X-GitHub-Login: emdnaia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Samsung ML-1660 (and similar GDI printers) can be configured on NixOS but have unfixable firmware bugs that prevent reliable printing. 

After 4+ hours debugging, I achieved ~20% success rate (2-3 test pages) before permanent lockup.
```
nixboot.kernelParams = [ "usbcore.autosuspend=-1" ];  # PRIMARY FIX
boot.blacklistedKernelModules = [ "usblp" ];
services.udev.extraRules = ''
  ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="04e8", ATTRS{idProduct}=="3301", ATTR{power/control}="on"
'';
services.printing = {
  enable = true;
  drivers = with pkgs; [ splix samsung-unified-linux-driver ];
  extraConf = ''MaxJobs 1'';
  browsing = true;
};
```
**Root Causes**

USB autosuspend (FIXED): Default 2-second suspend caused USB resets → printer firmware errors

usblp conflict (FIXED): Kernel module conflicted with CUPS libusb access

Firmware bug (UNFIXABLE): After processing jobs, printer reports STATUS:BUSY indefinitely, requires physical power cycle

**Evidence**

CUPS reports "Job completed" but STATUS:BUSY persists
Same issue reported in #459513 (Samsung SCX-3200)
Samsung GDI printers designed for Windows, poor Linux SPL driver support
Samsung ended printer support 2017, no firmware updates

**Recommendation**

Do not use Samsung GDI printers (ML-1660, ML-1640, SCX-3200) on Linux. Replace with IPP Everywhere printers (Brother HL-L2350DW, HP LaserJet Pro M15w).
This is NOT a NixOS bug - it's hardware/firmware incompatibility affecting all Linux distributions.

**Update**: Tried a similarly old Epson printer on that same system, instantly worked
