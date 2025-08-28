From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nrfutil: binary not patched to run
Date: Thu, 28 Aug 2025 08:42:47 +0000
Message-ID: <437836.c3232532458@nixpkgs.nixlore.dev>
In-Reply-To: <437836@nixpkgs.nixlore.dev>
References: <437836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437836#issuecomment-3232532458
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC: @h7x4 

Using patchelf on the tool makes it work:
```
patchelf --set-rpath "/nix/store/hzfgij1agxgbgjc5gy548x7chcm9dz84-systemd-257.7/lib:/nix/store/fksqvzy6pc1a4rbpyyiq4932m22aq5h4-xz-5.8.1-bin/lib" ~/.nrfutil/bin/nrfutil-device

patchelf \
  --set-interpreter /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 \
  --set-rpath /nix/store/hzfgij1agxgbgjc5gy548x7chcm9dz84-systemd-257.7/lib:/nix/store/83dmwwbipl1m8bg2857iyw5q9dli2fww-libcap-2.76-lib/lib \
  /home/pethod/.nrfutil/bin/nrfutil-device

/home/pethod/.nrfutil/bin/nrfutil-device
Usage: nrfutil device [OPTIONS] [COMMAND]

Commands:
  program                        
  erase                          Erase firmware on devices
  recover                        
  reset                          Reset devices
  fw-verify                      Verify firmware on devices
  protection-set                 Enable the readback protection on the specificed core of a
                                 device

/home/pethod/.nrfutil/bin/nrfutil-device device-info
WARNING: JLinkARM DLL not found. Devices that require J-Link will not be recognized correctly, and J-Link operations will not be available. Install SEGGER J-Link from https://www.segger.com/downloads/jlink/. Currently tested version: JLink_V8.42.

Error: Missing --traits or --serial-number options. Add at least one of the options or make sure you have exactly one supported device connected
```

Also the shared object for JLink, which requires the license compliance is missing.

Note: The JLink is the debugger interface (similar to OpenOCD) just proprietary (protocol as well as the FW in the debugger MCU on the Nordic Devkit).
