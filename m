From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nrfutil: binary not patched to run
Date: Thu, 28 Aug 2025 09:07:19 +0000
Message-ID: <437836.c3232623324@nixpkgs.nixlore.dev>
In-Reply-To: <437836@nixpkgs.nixlore.dev>
References: <437836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437836#issuecomment-3232623324
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the OpenOCD also does not help in this case as it's build without the JLink support.

```
sudo openocd -f interface/jlink.cfg -c "transport select swd" -f target/nrf52.cfg
Open On-Chip Debugger 0.12.0
Licensed under GNU GPL v2
For bug reports, read
	http://openocd.org/doc/doxygen/bugs.html
swd
Info : Listening on port 6666 for tcl connections
Info : Listening on port 4444 for telnet connections
Error: No J-Link device found


[nix-shell:~/nixpkgs]$ lsusb
...
Bus 001 Device 026: ID 1366:1069 SEGGER J-Link
...
```

The JLink has the missing libs in `segger-jlink-headless`.

```
find /nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/
/nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/
/nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/libjlinkarm.so.8.10.0
/nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/libjlinkarm.so.8
/nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/udev
/nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/udev/rules.d
/nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/udev/rules.d/99-jlink.rules
/nix/store/ny41xcrc056q6g7012apvsr0awv2ni4x-segger-jlink-810/lib/libjlinkarm.so
```

But the location of the binaries is hardcoded in the binaries:
```
[nix-shell:~/nixpkgs]$ strace -f -o nrfutil.log -e statx /tmp/nrfutil device device-info 
WARNING: JLinkARM DLL not found. Devices that require J-Link will not be recognized correctly, and J-Link operations will not be available. Install SEGGER J-Link from https://www.segger.com/downloads/jlink/. Currently tested version: JLink_V8.42.

Error: Missing --traits or --serial-number options. Add at least one of the options or make sure you have exactly one supported device connected

[nix-shell:~/nixpkgs]$ grep jlink nrfutil.log 
1986250 statx(AT_FDCWD, "/opt/SEGGER/JLink/libjlinkarm.so", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7ffd1873ac90) = -1 ENOENT (No such file or directory)
1986265 statx(AT_FDCWD, "/opt/SEGGER/JLink/libjlinkarm.so", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7faa791f0280) = -1 ENOENT (No such file or directory)
```
