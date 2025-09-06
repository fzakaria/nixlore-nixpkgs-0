From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Sat, 06 Sep 2025 16:09:10 +0000
Message-ID: <440671.c3262511259@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3262511259
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @h7x4 !

This patch fixes the first issue with the additional tools that are installed/downloaded during runtime.

Tested on `x86_64`. Will test also on the `aarch64` machine.

However, still it's not working due to Segger libraries "not being installed".
```
/nix/store/9x7g5lwsjicdc881rcmvs27p65v2pb77-nrfutil-8.1.1/bin/nrfutil-device device-info
WARNING: JLinkARM DLL not found. Devices that require J-Link will not be recognized correctly, and J-Link operations will not be available. Install SEGGER J-Link from https://www.segger.com/downloads/jlink/. Currently tested version: JLink_V8.60.

Error: Missing --traits or --serial-number options. Add at least one of the options or make sure you have exactly one supported device connected
``` 

```
strace -f -o nrfutil.log -e statx /nix/store/9x7g5lwsjicdc881rcmvs27p65v2pb77-nrfutil-8.1.1/bin/nrfutil-device device-info
WARNING: JLinkARM DLL not found. Devices that require J-Link will not be recognized correctly, and J-Link operations will not be available. Install SEGGER J-Link from https://www.segger.com/downloads/jlink/. Currently tested version: JLink_V8.60.

Error: Missing --traits or --serial-number options. Add at least one of the options or make sure you have exactly one supported device connected

 grep jlink nrfutil.log 
1880434 statx(AT_FDCWD, "/opt/SEGGER/JLink/libjlinkarm.so", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7fffed3054c0) = -1 ENOENT (No such file or directory)
1880457 statx(AT_FDCWD, "/opt/SEGGER/JLink/libjlinkarm.so", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7f345dded280) = -1 ENOENT (No such file or directory)
```
