From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxWithExtpack: refactor to avoid rebuilding virtualbox
Date: Tue, 10 Feb 2026 02:36:51 +0000
Message-ID: <488807.c3874986673@nixpkgs.nixlore.dev>
In-Reply-To: <488807@nixpkgs.nixlore.dev>
References: <488807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488807#issuecomment-3874986673
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488807`
Commit: [`c55a9f81b3eb4b052d395342d067c09687b890fe`](https://github.com/NixOS/nixpkgs/commit/c55a9f81b3eb4b052d395342d067c09687b890fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c55a9f81b3eb4b052d395342d067c09687b890fe..pull/488807/head))
Merge: [`52dfbda34951b6cf081298e67298ca17eee545b2`](https://github.com/NixOS/nixpkgs/commit/52dfbda34951b6cf081298e67298ca17eee545b2)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/21846787897

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_19.virtualbox)
- virtualboxKvm

  :white_check_mark: 15 packages built:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

---

Error logs: `x86_64-linux`

linuxPackages_latest.virtualbox
<pre>  CC [M]  combined-agnostic2.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxdrv.o
vboxdrv.o: warning: objtool: supdrvTracerCommonDeregisterImpl+0x3d: relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
vboxdrv.o: warning: objtool: .export_symbol+0x4f8: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
vboxdrv.o: warning: objtool: g_aFunctions+0xe30: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
vboxdrv.o: warning: objtool: g_pfnSupdrvProbeFireKernel+0x0: data relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
  MODPOST Module.symvers
ERROR: modpost: module vboxdrv uses symbol cr4_update_irqsoff from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
ERROR: modpost: module vboxdrv uses symbol cr4_read_shadow from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
ERROR: modpost: module vboxdrv uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[5]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[4]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:2005: modpost] Error 2
make[3]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/virtualbox-unwrapped-7.2.6-modsrc/vboxdrv&#x27;
make[2]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/build&#x27;
make[1]: *** [/build/virtualbox-unwrapped-7.2.6-modsrc/vboxdrv/Makefile-footer.gmk:146: vboxdrv] Error 2
make[1]: Leaving directory &#x27;/build/virtualbox-unwrapped-7.2.6-modsrc/vboxdrv&#x27;
make: *** [Makefile:78: vboxdrv] Error 2</pre>
