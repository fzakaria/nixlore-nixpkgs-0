From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_19.virtualboxGuestAdditions
Date: Mon, 06 Apr 2026 14:48:41 +0000
Message-ID: <506002.c4192893200@nixpkgs.nixlore.dev>
In-Reply-To: <506002@nixpkgs.nixlore.dev>
References: <506002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506002#issuecomment-4192893200
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have a very similar issue. I'm currently on the 6.19.9-zen1 kernel
```
error: Cannot build '/nix/store/schaqnsx3y0957l1flzlc5ankm18zz6d-virtualbox-modules-7.2.6-6.19.9.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/f7l8xlq273w5sw2ma5yr26mmgkybsl87-virtualbox-modules-7.2.6-6.19.9
       Last 25 log lines:
       >   CC [M]  SUPDrvSem.o
       >   CC [M]  SUPDrvTracer.o
       >   CC [M]  SUPLibAll.o
       >   CC [M]  common/string/strformatrt.o
       >   CC [M]  combined-agnostic1.o
       >   CC [M]  combined-agnostic2.o
       >   CC [M]  combined-os-specific.o
       >   LD [M]  vboxdrv.o
       > vboxdrv.o: warning: objtool: supdrvTracerCommonDeregisterImpl+0x3d: relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
       > vboxdrv.o: warning: objtool: .export_symbol+0x4f8: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
       > vboxdrv.o: warning: objtool: g_aFunctions+0xe30: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
       > vboxdrv.o: warning: objtool: g_pfnSupdrvProbeFireKernel+0x0: data relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
       >   MODPOST Module.symvers
       > ERROR: modpost: module vboxdrv uses symbol cr4_update_irqsoff from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
       > ERROR: modpost: module vboxdrv uses symbol cr4_read_shadow from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
       > ERROR: modpost: module vboxdrv uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
       > make[5]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
       > make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2013: modpost] Error 2
       > make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/virtualbox-7.2.6-modsrc/vboxdrv'
       > make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build'
       > make[1]: *** [/build/virtualbox-7.2.6-modsrc/vboxdrv/Makefile-footer.gmk:146: vboxdrv] Error 2
       > make[1]: Leaving directory '/build/virtualbox-7.2.6-modsrc/vboxdrv'
       > make: *** [Makefile:78: vboxdrv] Error 2
       For full logs, run:
         nix log /nix/store/schaqnsx3y0957l1flzlc5ankm18zz6d-virtualbox-modules-7.2.6-6.19.9.drv
error: Cannot build '/nix/store/il7j6wvq9cf1wj4h5qnhi8x7innwrarw-linux-zen-6.19.9-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ygd7yb2lsgy18xaxh8l21c088xk62a75-linux-zen-6.19.9-modules
error: Cannot build '/nix/store/cb4w7krkqrijj1ydijr7k340f1s256lf-nixos-system-olibook-26.05.20260401.6201e20.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mvsjaj1ayga3g2cnmdf8n0n9p2j0wfp5-nixos-system-olibook-26.05.20260401.6201e20
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/oli/nix-dots#nixosConfigurations."olibook".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
