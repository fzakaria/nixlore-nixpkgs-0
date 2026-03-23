From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages.lkrg
Date: Mon, 23 Mar 2026 13:03:58 +0000
Message-ID: <502633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502633
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```nix
boot.extraModulePackages = with config.boot.kernelPackages; [ lkrg ];
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/mg4xba5dr3g29c9jk5x3vg0c4wg2bldd-lkrg-1.0.0-6.19.9.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/xnq4z53chkqpj41mb9fawzqd2w68bkmm-lkrg-1.0.0-6.19.9
       Last 25 log lines:
       >   CC [M]  src/modules/integrity_timer/p_integrity_timer.o
       >   CC [M]  src/modules/integrity_timer/verify_kprobes/p_verify_kprobes.o
       >   CC [M]  src/modules/kmod/p_kmod.o
       >   CC [M]  src/modules/net/net.o
       >   CC [M]  src/modules/database/CPU.o
       >   CC [M]  src/modules/database/arch/x86/p_x86_metadata.o
       >   CC [M]  src/modules/database/arch/x86/p_switch_idt/p_switch_idt.o
       >   CC [M]  src/modules/database/arch/arm64/p_arm64_metadata.o
       >   CC [M]  src/modules/database/arch/arm/p_arm_metadata.o
       > src/modules/net/net.c: In function 'maybe_reconnect':
       > src/modules/net/net.c:143:45: error: passing argument 2 of 'sk->ops->connect' from incompatible pointer type [-Wincompatible-pointer-types]
       >   143 |         switch ((err = sk->ops->connect(sk, (struct sockaddr *)&saddr, sizeof(saddr), O_WRONLY))) {
       >       |                                             ^~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                                             |
       >       |                                             struct sockaddr *
       > src/modules/net/net.c:143:45: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
       >   CC [M]  src/modules/database/arch/p_arch_metadata.o
       > make[4]: *** [/nix/store/6dihdm3lw994cxi4ircrfqbmnyp918ry-linux-cachyos-hardened-6.19.9-dev/lib/modules/6.19.9-cachyos/source/scripts/Makefile.build:289: src/modules/net/net.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/6dihdm3lw994cxi4ircrfqbmnyp918ry-linux-cachyos-hardened-6.19.9-dev/lib/modules/6.19.9-cachyos/source/Makefile:2070: .] Error 2
       > make[2]: *** [/nix/store/6dihdm3lw994cxi4ircrfqbmnyp918ry-linux-cachyos-hardened-6.19.9-dev/lib/modules/6.19.9-cachyos/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/6dihdm3lw994cxi4ircrfqbmnyp918ry-linux-cachyos-hardened-6.19.9-dev/lib/modules/6.19.9-cachyos/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/6dihdm3lw994cxi4ircrfqbmnyp918ry-linux-cachyos-hardened-6.19.9-dev/lib/modules/6.19.9-cachyos/build'
       > make: *** [Makefile:88: all] Error 2
       For full logs, run:
         nix log /nix/store/mg4xba5dr3g29c9jk5x3vg0c4wg2bldd-lkrg-1.0.0-6.19.9.drv
```

### Additional context

_No response_

### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69-hardened1, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`
```

### Notify maintainers

@chivay 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502633
