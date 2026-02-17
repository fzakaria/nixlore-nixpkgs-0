From: "konekohana" <konekohana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_19.virtualbox
Date: Tue, 17 Feb 2026 16:31:42 +0000
Message-ID: <491434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491434
X-GitHub-Login: konekohana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run the following command:
```bash
nix build nixpkgs#linuxKernel.packages.linux_6_19.virtualbox
```
or build a nixos unstable system with this in `configuration.nix`
```nix
virtualisation.virtualbox.host.enable = true;
boot.kernelPackages = pkgs.linuxPackages_latest;
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321915470

### Relevant log output

```console
error: builder for '/nix/store/p714nxv1wwpygkzf1fakm2226rzl6y20-virtualbox-modules-7.2.6-6.19.drv' failed with exit code 2;
       last 25 log lines:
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
       > make[5]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
       > make[4]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:2005: modpost] Error 2
       > make[3]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/virtualbox-7.2.6-modsrc/vboxdrv'
       > make[2]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/build'
       > make[1]: *** [/build/virtualbox-7.2.6-modsrc/vboxdrv/Makefile-footer.gmk:146: vboxdrv] Error 2
       > make[1]: Leaving directory '/build/virtualbox-7.2.6-modsrc/vboxdrv'
       > make: *** [Makefile:78: vboxdrv] Error 2
       For full logs, run 'nix log /nix/store/p714nxv1wwpygkzf1fakm2226rzl6y20-virtualbox-modules-7.2.6-6.19.drv'.
```

### Additional context

Virtualbox modules build error with `linuxPackages_latest` kernel.

### System metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/hana/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/hana/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/hana/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/hana/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/7ghfjg08m0ijxhpwkaacl0yhhh4pnd99-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ns9ird7j1kbvjlz2fv2xsrkk8n9y0dsi-lix-2.93.3/share`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`


### Notify maintainers

@FriedrichAltheide @blitz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491434
