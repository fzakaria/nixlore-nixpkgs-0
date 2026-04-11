From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_19.virtualbox
Date: Sat, 11 Apr 2026 08:32:04 +0000
Message-ID: <491434.c4229111699@nixpkgs.nixlore.dev>
In-Reply-To: <491434@nixpkgs.nixlore.dev>
References: <491434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491434#issuecomment-4229111699
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm seeing the same failure on NixOS 25.11 stable.
```
Running phase: unpackPhase
unpacking source archive /nix/store/215bsnq5wn2gbxwzfa46a6bzl7byf53r-virtualbox-7.2.4-modsrc
source root is virtualbox-7.2.4-modsrc
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j3 SHELL=/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/bash INSTALL_MOD_PATH=\$\(out\)
=== Building 'vboxdrv' module ===
make[1]: Entering directory '/build/virtualbox-7.2.4-modsrc/vboxdrv'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/ybymxd2r912kj4fh0r1mq6c8fprav8a6-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build M=/build/virtualbox-7.2.4-modsrc/vboxdrv SRCROOT=/build/virtualbox-7.2.4-modsrc/vboxdrv -j3 modules
make[2]: Entering directory '/nix/store/ybymxd2r912kj4fh0r1mq6c8fprav8a6-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build'
make[2]: warning: -j3 forced in submake: resetting jobserver mode.
make[3]: Entering directory '/build/virtualbox-7.2.4-modsrc/vboxdrv'
  CC [M]  linux/SUPDrv-linux.o
  CC [M]  SUPDrv.o
  CC [M]  SUPDrvGip.o
  CC [M]  SUPDrvSem.o
  CC [M]  SUPDrvTracer.o
  CC [M]  SUPLibAll.o
  CC [M]  common/string/strformatrt.o
  CC [M]  combined-agnostic1.o
  CC [M]  combined-agnostic2.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxdrv.o
vboxdrv.o: warning: objtool: supdrvTracerCommonDeregisterImpl+0x3c: relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
vboxdrv.o: warning: objtool: .export_symbol+0x4f8: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
vboxdrv.o: warning: objtool: g_aFunctions+0xe30: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
vboxdrv.o: warning: objtool: g_pfnSupdrvProbeFireKernel+0x0: data relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
  MODPOST Module.symvers
ERROR: modpost: module vboxdrv uses symbol cr4_update_irqsoff from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
ERROR: modpost: module vboxdrv uses symbol cr4_read_shadow from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[5]: *** [/nix/store/ybymxd2r912kj4fh0r1mq6c8fprav8a6-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[4]: *** [/nix/store/ybymxd2r912kj4fh0r1mq6c8fprav8a6-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2013: modpost] Error 2
make[3]: *** [/nix/store/ybymxd2r912kj4fh0r1mq6c8fprav8a6-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/virtualbox-7.2.4-modsrc/vboxdrv'
make[2]: *** [/nix/store/ybymxd2r912kj4fh0r1mq6c8fprav8a6-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/ybymxd2r912kj4fh0r1mq6c8fprav8a6-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build'
make[1]: *** [/build/virtualbox-7.2.4-modsrc/vboxdrv/Makefile-footer.gmk:146: vboxdrv] Error 2
make[1]: Leaving directory '/build/virtualbox-7.2.4-modsrc/vboxdrv'
make: *** [Makefile:78: vboxdrv] Error 2
```
