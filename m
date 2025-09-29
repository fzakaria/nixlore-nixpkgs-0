From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta: Failed to compile
Date: Mon, 29 Sep 2025 09:03:36 +0000
Message-ID: <447119.c3345812151@nixpkgs.nixlore.dev>
In-Reply-To: <447119@nixpkgs.nixlore.dev>
References: <447119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447119#issuecomment-3345812151
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed the same for `open: false`

```
error: builder for '/nix/store/fihzwh3k2nk0x5s7v33rjd9swkj0gjik-nvidia-x11-570.123.14-6.16.7.drv' failed with exit code 2;
       last 25 log lines:
       >    30 | #include "nv-firmware.h"
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv.o] Error 1
       > nvidia/nv-dmabuf.c:24:10: fatal error: nv-dmabuf.h: No such file or directory
       >    24 | #include "nv-dmabuf.h"
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
       > nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
       >    25 | #include "nv-pci-types.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv-pci.o] Error 1
       > nvidia/nv-i2c.c:28:10: fatal error: os-interface.h: No such file or directory
       >    28 | #include "os-interface.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv-i2c.o] Error 1
       > make[3]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/Makefile:2001: .] Error 2
       > make[2]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-570.123.14/kernel'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source'
       > make: *** [Makefile:115: modules] Error 2
       For full logs, run:
         nix log /nix/store/fihzwh3k2nk0x5s7v33rjd9swkj0gjik-nvidia-x11-570.123.14-6.16.7.drv
error: 1 dependencies of derivation '/nix/store/3yzly3kpnf3aglvx96647nzp59d4dw4k-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d2qg2340aaiig9slivwr2022vvwzy4qz-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lirqx3yylshjn772c1cbkih51km5303y-linux-zen-6.16.7-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3lk1vxi37416a1xg229lb3hhxkbhfi4h-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xzmzb518hyan1dz3vz15c50j1ypm88il-nixos-system-tank0-25.05.20250925.25e53aa.drv' failed to build
```
