From: "poe84it" <poe84it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
Date: Sun, 23 Aug 2026 08:27:27 +0000
Message-ID: <554929.c5385058474@nixpkgs.nixlore.dev>
In-Reply-To: <554929@nixpkgs.nixlore.dev>
References: <554929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554929#issuecomment-5385058474
X-GitHub-Login: poe84it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, even if applied as an effective patch (a6b32b20ab1838a665d0061d6d59819813f9167d), the build is not fixed.

Here is another relevant log output after the patching:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3fi8l7sp2fv3q7iqz17j7w0yx7wiyapi-nvidia-x11-340.108-modsrc
source root is nvidia-x11-340.108-modsrc
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/rzl7zd3zx56vl7m55x1l49sr4xx2bb7y-bash-5.3p9/bin/bash CC=/nix/store/2limljgc50jy76vg388ldgggcjhhkhav-gcc-15.2.0/bin/gcc LD=/nix/store/7fpa17hpgqqs084lk08j0mwmc5xpbyf4-binutils-2.46/bin/ld AR=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/7fpa17hpgqqs084lk08j0mwmc5xpbyf4-binutils-2.46/bin/strip OBJCOPY=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/25771zf6h2dryp8d3i65gyg17mmphy9v-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/25771zf6h2dryp8d3i65gyg17mmphy9v-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build IGNORE_PREEMPT_RT_PRESENCE=1 SYSSRC=/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source SYSOUT=/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build MODLIB=\$\(out\)/lib/modules/6.6.152 DATE= TARGET_ARCH=x86_64
NVIDIA: calling KBUILD...
make[1]: Entering directory '/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source'
make  -C /nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build \
-f /nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source/Makefile modules
make[2]: Entering directory '/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build'
make --no-print-directory -C /nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build \
-f /nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source/Makefile modules
make -f /nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source/scripts/Makefile.build obj=/build/nvidia-x11-340.108-modsrc need-builtin=1 need-modorder=1 
/bin/sh: can't open '/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build/conftest.sh': No such file or directory
make[4]: *** No rule to make target '/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build/conftest.sh', needed by 'conftest-compile-test'.  Stop.
make[4]: *** Waiting for unfinished jobs....
# cmd_mod /build/nvidia-x11-340.108-modsrc/nvidia.mod
  printf '%s\n'   nv-kernel.o nv.o nv-acpi.o nv-chrdev.o nv-cray.o nv-dma.o nv-drm.o nv-gvi.o nv-i2c.o nv-mempool.o nv-mmap.o nv-p2p.o nv-pat.o nv-procfs.o nv-usermap.o nv-vm.o nv-vtophys.o os-interface.o os-mlock.o os-pci.o os-registry.o os-smp.o os-usermap.o nv_uvm_interface.o nv-frontend.o | awk '!x[$0]++ { print("/build/nvidia-x11-340.108-modsrc/"$0) }' > /build/nvidia-x11-340.108-modsrc/nvidia.mod
make[3]: *** [/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source/Makefile:1933: /build/nvidia-x11-340.108-modsrc] Error 2
make[2]: *** [/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source/Makefile:234: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build'
make[1]: *** [Makefile:234: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/source'
NVIDIA: left KBUILD.
nvidia.ko failed to build!
make: *** [Makefile:202: nvidia.ko] Error 1

```
