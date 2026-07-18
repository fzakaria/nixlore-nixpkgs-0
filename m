From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: apitrace
Date: Sat, 18 Jul 2026 20:09:49 +0000
Message-ID: <543310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543310
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. Set gcc.arch to `haswell` (or any other arch that supports BMI2)
2. Try to build `apitrace`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
/nix/store/xmkra5gbc2nlngqi3lvkqxy1g4qxjzq0-binutils-2.46/bin/ld.bfd: /build/ccd8JDK6.ltrans5.ltrans.o: in function `ZSTD_decodeLiteralsBlock':
<artificial>:(.text+0x6d4f): undefined reference to `HUF_decompress4X2_usingDTable_internal_fast_asm_loop'
/nix/store/xmkra5gbc2nlngqi3lvkqxy1g4qxjzq0-binutils-2.46/bin/ld.bfd: <artificial>:(.text+0x75d4): undefined reference to `HUF_decompress4X2_usingDTable_internal_fast_asm_loop'
/nix/store/xmkra5gbc2nlngqi3lvkqxy1g4qxjzq0-binutils-2.46/bin/ld.bfd: /build/ccd8JDK6.ltrans13.ltrans.o: in function `HUF_decompress4X1_usingDTable_internal.lto_priv.0':
<artificial>:(.text+0x41b4): undefined reference to `HUF_decompress4X1_usingDTable_internal_fast_asm_loop'
/nix/store/xmkra5gbc2nlngqi3lvkqxy1g4qxjzq0-binutils-2.46/bin/ld.bfd: ../apitrace: hidden symbol `HUF_decompress4X1_usingDTable_internal_fast_asm_loop' isn't defined
/nix/store/xmkra5gbc2nlngqi3lvkqxy1g4qxjzq0-binutils-2.46/bin/ld.bfd: final link failed: bad value
collect2: error: ld returned 1 exit status
make[2]: *** [cli/CMakeFiles/apitrace.dir/build.make:368: apitrace] Error 1
make[1]: *** [CMakeFiles/Makefile2:1450: cli/CMakeFiles/apitrace.dir/all] Error 2
```
### Additional context

Root cause: when `__BMI2__` is defined (as it is by `-march=haswell`), zstd's `portability_macros.h` enables `ZSTD_ENABLE_ASM_X86_64_BMI2`. However, the build doesn't build or link `huf_decompress_amd64.S`, leading to the undefined symbol error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.4937.8eeec934ae0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rkjnsn/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rkjnsn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rkjnsn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rkjnsn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04485vjl95k8lpdpl9jzmyvkj3gjbyh3-lix-2.94.2/share`
 - channels(root): `""`
 - channels(rkjnsn): `""`
 - nixpkgs: `/var/lib/nix-channels/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543310
