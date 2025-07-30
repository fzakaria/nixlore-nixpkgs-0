From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Wed, 30 Jul 2025 20:31:47 +0000
Message-ID: <429624.c3137737952@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3137737952
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have exactly this error when I comment out, `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;` -- which I needed to support my 5080.

With it uncommented, I have a different set of errors now:

```
error: builder for '/nix/store/kh6v1aplm269ngyadwc0q29d9m7wl0yv-nvidia-x11-575.51.02-6.16.drv' failed with exit code 2;
       last 25 log lines:
       >    30 | #include "nv-firmware.h"
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > nvidia/nv-platform.c:32:10: fatal error: nv-platform.h: No such file or directory
       >    32 | #include "nv-platform.h"
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv.o] Error 1
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-platform.o] Error 1
       > nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
       >    25 | #include "nv-pci-types.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-pci.o] Error 1
       > nvidia/nv-backlight.c:28:10: fatal error: os-interface.h: No such file or directory
       >    28 | #include "os-interface.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-backlight.o] Error 1
       > make[3]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-575.51.02/kernel'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source'
       > make: *** [Makefile:140: modules] Error 2
       For full logs, run:
         nix log /nix/store/kh6v1aplm269ngyadwc0q29d9m7wl0yv-nvidia-x11-575.51.02-6.16.drv
```

I'm on nixos-25.05.
