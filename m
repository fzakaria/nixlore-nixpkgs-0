From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: fix build on microblaze
Date: Thu, 29 Oct 2026 08:25:08 +0000
Message-ID: <580426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580426
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**AI disclosure:** I fed the initial build failure into an LLM which led me to https://sourceware.org/git/gitweb.cgi?p=glibc.git;h=23645707f12f2dd9d80b51effb2d9618a7b65565, after which I fixed the issue and wrote the patch myself.

Trying to build glibc on `microblazeel-linux` currently fails with an error similar to the following:
``` shell
nix-build -E '{ pkgs ? import <nixpkgs> { crossSystem = "microblazeel-linux"; } }: pkgs.glibc'
```
```
/nix/store/dwdc530mcfy4vqsymg6zrbsfywz3mmb3-microblazeel-unknown-linux-gnu-binutils-2.46/bin/microblazeel-unknown-linux-gnu-ld.bfd: BFD (GNU Binutils) 2.46 assertion fail /build/binutils-with-gold-2.46/bfd/elf32-microblaze.c:1588
/nix/store/dwdc530mcfy4vqsymg6zrbsfywz3mmb3-microblazeel-unknown-linux-gnu-binutils-2.46/bin/microblazeel-unknown-linux-gnu-ld.bfd: /build/glibc-2.44/build/csu/crt1.o: probably compiled without -fPIC?
/nix/store/dwdc530mcfy4vqsymg6zrbsfywz3mmb3-microblazeel-unknown-linux-gnu-binutils-2.46/bin/microblazeel-unknown-linux-gnu-ld.bfd: final link failed: bad value
collect2: error: ld returned 1 exit status
make[2]: *** [../Rules:269: /build/glibc-2.44/build/locale/locale] Error 1
```
[glibc's microblaze configure.ac](https://sourceware.org/git/?p=glibc.git;a=blob;f=sysdeps/microblaze/configure.ac;hb=HEAD) explicitly makes sure `-fno-pie` is passed around everywhere, although this appears to not be enough (adding `-no-pie` to `env.NIX_CFLAGS_COMPILE` simply fails the build earlier).

This seems to be a more general GCC bug (some issues were reported several years ago https://gcc.gnu.org/bugzilla/show_bug.cgi?id=103613), although strangely enough these PIE issues do not seem to affect all programs:
```c
#include <stdio.h>

int main() {
    printf("Test\n");
}
```
```shell
microblazeel-unknown-linux-gnu-gcc -pie test.c
file a.out
```
```
a.out: ELF 32-bit LSB pie executable, Xilinx MicroBlaze 32-bit RISC, version 1 (SYSV), dynamically linked, interpreter /nix/store/kjpxjq6vqyr0fn0y9kcj8yb6wkradl0l-glibc-microblazeel-unknown-linux-gnu-2.44-57/lib/ld.so.1, for GNU/Linux 3.10.0, not stripped
```
(The cross GCC/glibc was built from this PR.)

As a less contrived example, `busybox.override { extraConfig = "CONFIG_PIE y"; };` works fine.

All this is to say, PIE seems to cause sporadic issues with certain packages when cross compiling to MicroBlaze, and I think it makes more sense to disable it by default instead of hunting down every instance in which it causes an issue.

The upshot is that since there are very few people targeting userspace MicroBlaze, it causes problems in stdenv (corroborated in upstream glibc/gcc) and it's not that hard to opt into PIE via `env.NIX_CFLAGS_COMPILE`, I think it is fine to disable PIE by default.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580426
base-commit: c71de805173a1a8c5ff8e4260f99e1740a00e96e
