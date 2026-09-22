From: "andynolife" <andynolife@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tp_smapi-0.45-7.2.6
Date: Tue, 22 Sep 2026 09:54:56 +0000
Message-ID: <565795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565795
X-GitHub-Login: andynolife
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Rebuilding
tp_smapi failed to build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/346537698

### Relevant log output
```console
building the system configuration...
error: Cannot build '/nix/store/bxh8n4z4r14rpafpmyqg9ni9dklgcbd2-tp_smapi-0.45-7.2.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/7klsbvs2ls3xf7np2alc9kqmqaxzjpag-tp_smapi-0.45-7.2.6
       Last 25 log lines:
       > make[1]: Entering directory '/nix/store/ql1wq8602fnd8lfb1xvb6vpwpn1nvg6v-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/build'
       > make[2]: Entering directory '/build/source'
       >   CC [M]  thinkpad_ec.o
       >   CC [M]  tp_smapi.o
       >   CC [M]  hdaps.o
       > tp_smapi.c: In function 'show_tp_ec_bat_str':
       > tp_smapi.c:672:9: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
       >   672 |         strncpy(buf, (char *)row+offset, maxlen);
       >       |         ^~~~~~~
       > tp_smapi.c:47:1: note: include '<string.h>' or provide a declaration of 'strncpy'
       >    46 | #include <linux/platform_device.h>
       >   +++ |+#include <string.h>
       >    47 | #include <asm/uaccess.h>
       > tp_smapi.c:672:9: warning: incompatible implicit declaration of built-in function 'strncpy' [-Wbuiltin-declaration-mismatch]
       >   672 |         strncpy(buf, (char *)row+offset, maxlen);
       >       |         ^~~~~~~
       > tp_smapi.c:672:9: note: include '<string.h>' or provide a declaration of 'strncpy'
       > make[4]: *** [/nix/store/ql1wq8602fnd8lfb1xvb6vpwpn1nvg6v-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/scripts/Makefile.build:289: tp_smapi.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/ql1wq8602fnd8lfb1xvb6vpwpn1nvg6v-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/Makefile:2201: .] Error 2
       > make[2]: *** [/nix/store/ql1wq8602fnd8lfb1xvb6vpwpn1nvg6v-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/ql1wq8602fnd8lfb1xvb6vpwpn1nvg6v-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/ql1wq8602fnd8lfb1xvb6vpwpn1nvg6v-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/build'
       > make: *** [Makefile:46: modules] Error 2
       For full logs, run:
         nix log /nix/store/bxh8n4z4r14rpafpmyqg9ni9dklgcbd2-tp_smapi-0.45-7.2.6.drv
error: Cannot build '/nix/store/i6s3w6jan1fycq0q1bg3r9jfa3g7cfsv-linux-zen-7.2.6-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xpnbb9dphz15jjvrzx2wcwhhz4g7y5s2-linux-zen-7.2.6-modules
error: Cannot build '/nix/store/r2m9mkjy740w4c5m5xiqb3kyxsz3h8pp-nixos-system-nixos-26.11.20260920.44a9189.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qvqdnfg67gdf01swmndycaynch613gpq-nixos-system-nixos-26.11.20260920.44a9189
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

the build failure also occurs to other 7.2.6 kernels.

Using default kernels (not latest) fixed the issue

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260916.b1b8759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/0pci4p12dvimf6d7p4674ykvcjwsaq6a-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565795
