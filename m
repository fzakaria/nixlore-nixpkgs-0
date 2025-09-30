From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tuxedo-drivers-6.16.9-4.12.2
Date: Tue, 30 Sep 2025 13:29:21 +0000
Message-ID: <447483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447483
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

`boot.kernelPackages = pkgs.linuxPackages_6_16;`
I tried to update to kernel version 6.16, but seemingly I cannot with the current version of tuxedo-drivers in stable, as these fail to compile.

I also tried to use unstable for the kernel, which then fails differently:
```
kernel version is 6.16.9
root module: nvme
modprobe: FATAL: Module nvme not found in directory /nix/store/rkldkjsh9vcmfq50qkcz1c3vldp95qk8-linux-6.16.9-modules/lib/modules/6.16.9
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308546590#tabs-summary

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qz37bslszc5fg6krsbkhazav1048dqcy-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/build KERNELRELEASE=6.16.9 KDIR=/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/build INSTALL_MOD_PATH=/nix/store/hggldl8z2jf811qlpagfkishgr0vy2q5-tuxedo-drivers-6.16.9-4.12.2
make -C /nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/build M=/build/source  -- INSTALL_MOD_PATH=/nix/store/hggldl8z2jf811qlpagfkishgr0vy2q5-tuxedo-drivers-6.16.9-4.12.2 KDIR=/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/build KERNELRELEASE=6.16.9 KBUILD_OUTPUT=/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/build CROSS_COMPILE= ARCH=x86_64 SHELL=/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash modules
make[1]: Entering directory '/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/build'
make[2]: Entering directory '/build/source'
  CC [M]  src/clevo_acpi.o
  CC [M]  src/clevo_wmi.o
  CC [M]  src/tuxedo_keyboard.o
  CC [M]  src/uniwill_wmi.o
  CC [M]  src/ite_8291/ite_8291.o
  CC [M]  src/ite_8291_lb/ite_8291_lb.o
  CC [M]  src/ite_8297/ite_8297.o
  CC [M]  src/ite_829x/ite_829x.o
  CC [M]  src/tuxedo_compatibility_check/tuxedo_compatibility_check.o
In file included from [01m[Ksrc/tuxedo_compatibility_check/tuxedo_compatibility_check.c:25[m[K:
[01m[Ksrc/tuxedo_compatibility_check/tuxedo_compatibility_check.c:160:23:[m[K [01;31m[Kerror: [m[K'[01m[KINTEL_ATOM_AIRMONT_MID[m[K' undeclared here (not in a function); did you mean '[01m[KINTEL_ATOM_AIRMONT_NP[m[K'?
  160 |         X86_MATCH_VFM([01;31m[KINTEL_ATOM_AIRMONT_MID[m[K, NULL),
      |                       [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/arch/x86/include/asm/cpu_device_id.h:78:27:[m[K [01;36m[Knote: [m[Kin definition of macro '[01m[KX86_MATCH_CPU[m[K'
   78 |         .vendor         = [01;36m[K_vendor[m[K,                                      \
      |                           [01;36m[K^~~~~~~[m[K
[01m[K/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/arch/x86/include/asm/cpu_device_id.h:161:23:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KVFM_VENDOR[m[K'
  161 |         X86_MATCH_CPU([01;36m[KVFM_VENDOR[m[K(vfm), VFM_FAMILY(vfm), VFM_MODEL(vfm),         \
      |                       [01;36m[K^~~~~~~~~~[m[K
[01m[Ksrc/tuxedo_compatibility_check/tuxedo_compatibility_check.c:160:9:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KX86_MATCH_VFM[m[K'
  160 |         [01;36m[KX86_MATCH_VFM[m[K(INTEL_ATOM_AIRMONT_MID, NULL),
      |         [01;36m[K^~~~~~~~~~~~~[m[K
make[6]: *** [/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/scripts/Makefile.build:287: src/tuxedo_compatibility_check/tuxedo_compatibility_check.o] Error 1
make[5]: *** [/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/scripts/Makefile.build:555: src/tuxedo_compatibility_check] Error 2
make[4]: *** [/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/scripts/Makefile.build:555: src] Error 2
make[3]: *** [/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/awk04f5g054m7yjk7zzdwxyvgxz4lnw4-linux-6.16.9-dev/lib/modules/6.16.9/build'
make: *** [Makefile:10: all] Error 2
```

### Additional context

The hydra build is not exactly the correct linux kernel version, but further searches just throw 500 Internal Server Errors.

So I guess a backport should fix this? I couldn't find any open issues and it seems like a problem more people would have, so I'm wondering if I'm missing something.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, unstable"`
 - nixpkgs: `/nix/store/1l18ynbd52x2xq8asyqbdhdngwvhvich-source`

### Notify maintainers

@CutestNekoAqua 
@blanky0230 
@Keksgesicht 
@xaverdh 
@XBagon 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447483
