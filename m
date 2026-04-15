From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/systems, gcc, glibc: add HPPA (PA-RISC) cross-compilation target
Date: Wed, 15 Apr 2026 03:18:52 +0000
Message-ID: <510161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510161
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cross-compilation support for HPPA ([PA-RISC](https://en.wikipedia.org/wiki/PA-RISC)), a 32-bit big-endian architecture with GCC, glibc, and Linux kernel support. Has an active [Debian port](https://www.debian.org/ports/hppa/) and [Gentoo support](https://wiki.gentoo.org/wiki/Handbook:HPPA).

### HPPA-specific fixes

HPPA has several architectural quirks requiring targeted fixes:
- `libgcc_s.so.4` (major version 4, not 1)
- No `crti.S`/`crtn.S` (same as LoongArch64/S390/Alpha)
- Upward-growing stack — `-fstack-clash-protection` unsupported
- Remove stale glibc `PIE_UNSUPPORTED` workaround (binutils <2.38 bug, long fixed)
- Dynamic linker: `/lib/ld.so.1`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

### Validation (`1da60b03c94e`)
```console
$ nix-instantiate --eval --strict --json lib/tests/systems.nix
[]
$ nix-build --no-out-link -A pkgsCross.hppa.hello --option max-jobs 2
/nix/store/cwzlpip5ms70yfz0ss5bd9byxm39yi6m-hello-hppa-unknown-linux-gnu-2.12.3
$ qemu-hppa /nix/store/cwzlpip5ms70yfz0ss5bd9byxm39yi6m-hello-hppa-unknown-linux-gnu-2.12.3/bin/hello
Hello, world!
```
```text
checking for broken __attribute__((alias()))... no
```
AI assistance (patch, validation, description/template update): Pi (`gpt-6.2-sol`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510161
base-commit: 276ffc24b2c9cfc457b030ea22adea3cb8fbc5f3
