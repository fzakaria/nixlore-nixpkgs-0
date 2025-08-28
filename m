From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_*.evdi
Date: Thu, 28 Aug 2025 08:01:46 +0000
Message-ID: <437311.c3232387574@nixpkgs.nixlore.dev>
In-Reply-To: <437311@nixpkgs.nixlore.dev>
References: <437311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437311#issuecomment-3232387574
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following patch:

```diff
diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index efb6dd966e..afe6777405 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -2,8 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   kernel,
   kernelModuleMakeFlags,
+  pkg-config,
   libdrm,
   python3,
 }:
@@ -26,13 +28,30 @@
     hash = "sha256-xB3AHg9t/X8vw5p7ohFQ+WuMjb1P8DAP3pROiwWkVPs=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/DisplayLink/evdi/commit/ae34f70a02552b41697ba753323427281e977e17.patch";
+      hash = "sha256-mBXIKaczo0ROotgNC9LF6C4b5lwXLdHj/CcSpRL7fMU=";
+    })
+    (fetchpatch {
+      url = "https://github.com/DisplayLink/evdi/commit/3673a4b34d386921fc323ddbd2ef0e000022e2d4.patch";
+      hash = "sha256-RyW/Fj/aNAViVb+8AyXkcqXa8VmtfVwG4NbYr3U/WU0=";
+    })
+    (fetchpatch {
+      url = "https://github.com/DisplayLink/evdi/commit/1a80d7f4a8d1e0e002b7e9975a1ee69723e2cdc9.patch";
+      hash = "sha256-FqCmYyy0j8maqxoS8ACW6L2+ykJq+lGXUytvzOEXWdM=";
+    })
+  ];
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error"
     "-Wno-error=discarded-qualifiers" # for Linux 4.19 compatibility
     "-Wno-error=sign-compare"
   ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+    pkg-config
+  ];
```

I get a different error:

```
❯ nix-build -A linuxKernel.packages.linux_6_16.evdi
this derivation will be built:
  /nix/store/2vlabirk7xjwfpzzwwsfzxbl7ilmvl8s-evdi-1.14.10.drv
building '/nix/store/2vlabirk7xjwfpzzwwsfzxbl7ilmvl8s-evdi-1.14.10.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/4lsj6f5rzk46bpbgzm011hbgni4cp3wf-source
source root is source
Running phase: patchPhase
applying patch /nix/store/4xsgphf1fdls02v37fdnq83d1gz8s5w3-ae34f70a02552b41697ba753323427281e977e17.patch
patching file module/Makefile
patching file module/evdi_gem.c
patching file module/evdi_painter.c
applying patch /nix/store/ybvk1c2zf89gdgns50lmr62g5gb1njfp-3673a4b34d386921fc323ddbd2ef0e000022e2d4.patch
patching file library/evdi_procfs.c
applying patch /nix/store/ha4iljc9s01apb0by253f3j8pjrzmrqm-1a80d7f4a8d1e0e002b7e9975a1ee69723e2cdc9.patch
patching file module/evdi_drm_drv.h
patching file module/evdi_fb.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash CC=/nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc LD=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld AR=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/strip OBJCOPY=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/build KVER=6.16.3 KDIR=/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/build
CFLAGS="-isystem./include -isystem./include/uapi -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C module -j8 --jobserver-auth=fifo:/build/GMfifo52
CFLAGS="-I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C library -j8 --jobserver-auth=fifo:/build/GMfifo52
CXXFLAGS="-I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare " make -C pyevdi -j8 --jobserver-auth=fifo:/build/GMfifo52
make[1]: Entering directory '/build/source/module'
make[1]: Entering directory '/build/source/library'
make[1]: warning: -j8 forced in submake: resetting jobserver mode.
make[1]: warning: -j8 forced in submake: resetting jobserver mode.
/nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_lib.o evdi_lib.c
make[1]: Entering directory '/build/source/pyevdi'
make[1]: warning: -j8 forced in submake: resetting jobserver mode.
/nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_procfs.o evdi_procfs.c
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Buffer.cpp
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Card.cpp
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c PyEvdi.cpp
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Stats.cpp
Makefile:9: /etc/os-release: No such file or directory
make[1]: *** No rule to make target '/etc/os-release'.  Stop.
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:13: module] Error 2
make: *** Waiting for unfinished jobs....
/nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc evdi_lib.o evdi_procfs.o -shared -Wl,-soname,libevdi.so.1 -o libevdi.so.1.14.10 -lc -lgcc 
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:29: libevdi.so.1.14.10] Error 1
make[1]: Leaving directory '/build/source/library'
make: *** [Makefile:16: library] Error 2
g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:36: PyEvdi$(python3-config)] Error 1
make[1]: *** Waiting for unfinished jobs....
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:36: PyEvdi$(--extension-suffix)] Error 1
make[1]: Leaving directory '/build/source/pyevdi'
make: *** [Makefile:19: pyevdi] Error 2
error: builder for '/nix/store/2vlabirk7xjwfpzzwwsfzxbl7ilmvl8s-evdi-1.14.10.drv' failed with exit code 2;
       last 50 log lines:
       > patching file module/Makefile
       > patching file module/evdi_gem.c
       > patching file module/evdi_painter.c
       > applying patch /nix/store/ybvk1c2zf89gdgns50lmr62g5gb1njfp-3673a4b34d386921fc323ddbd2ef0e000022e2d4.patch
       > patching file library/evdi_procfs.c
       > applying patch /nix/store/ha4iljc9s01apb0by253f3j8pjrzmrqm-1a80d7f4a8d1e0e002b7e9975a1ee69723e2cdc9.patch
       > patching file module/evdi_drm_drv.h
       > patching file module/evdi_fb.c
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: -j8 SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash CC=/nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc LD=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld AR=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/strip OBJCOPY=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/build KVER=6.16.3 KDIR=/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/build
       > CFLAGS="-isystem./include -isystem./include/uapi -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C module -j8 --jobserver-auth=fifo:/build/GMfifo52
       > CFLAGS="-I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C library -j8 --jobserver-auth=fifo:/build/GMfifo52
       > CXXFLAGS="-I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare " make -C pyevdi -j8 --jobserver-auth=fifo:/build/GMfifo52
       > make[1]: Entering directory '/build/source/module'
       > make[1]: Entering directory '/build/source/library'
       > make[1]: warning: -j8 forced in submake: resetting jobserver mode.
       > make[1]: warning: -j8 forced in submake: resetting jobserver mode.
       > /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_lib.o evdi_lib.c
       > make[1]: Entering directory '/build/source/pyevdi'
       > make[1]: warning: -j8 forced in submake: resetting jobserver mode.
       > /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_procfs.o evdi_procfs.c
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Buffer.cpp
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Card.cpp
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c PyEvdi.cpp
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Stats.cpp
       > Makefile:9: /etc/os-release: No such file or directory
       > make[1]: *** No rule to make target '/etc/os-release'.  Stop.
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > make: *** Waiting for unfinished jobs....
       > /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc evdi_lib.o evdi_procfs.o -shared -Wl,-soname,libevdi.so.1 -o libevdi.so.1.14.10 -lc -lgcc
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find crti.o: No such file or directory
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:29: libevdi.so.1.14.10] Error 1
       > make[1]: Leaving directory '/build/source/library'
       > make: *** [Makefile:16: library] Error 2
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:36: PyEvdi$(python3-config)] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:36: PyEvdi$(--extension-suffix)] Error 1
       > make[1]: Leaving directory '/build/source/pyevdi'
       > make: *** [Makefile:19: pyevdi] Error 2
       For full logs, run:
         nix log /nix/store/2vlabirk7xjwfpzzwwsfzxbl7ilmvl8s-evdi-1.14.10.drv
```

I am not yet able to pass this issue. Help required.
