From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Sun, 22 Feb 2026 17:11:25 +0000
Message-ID: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rustc 1.98 added official support for powerpc64-unknown-linux-gnuabielfv2! They just name it not quite that: https://doc.rust-lang.org/nightly/rustc/platform-support/powerpc64-unknown-linux-gnuelfv2.html

---

Fixes i.e. `pkgsCross.ppc64-elfv2.fd`.

I don't know if this has come up in your cross ppc64-elfv2 deployments for work, but CC @minijackson just in case.
```
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer-testing)> file /nix/store/pvsmsnp5ghwvv6mfcac5lcmakk5wqnrq-fd-powerpc64-unknown-linux-gnuabielfv1-10.5.0/bin/fd
/nix/store/pvsmsnp5ghwvv6mfcac5lcmakk5wqnrq-fd-powerpc64-unknown-linux-gnuabielfv1-10.5.0/bin/fd: ELF 64-bit MSB pie executable, 64-bit PowerPC or cisco 7500, Power ELF V1 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/1jc1lk03jpvx5vlf25vvblvr56s1zbmm-glibc-powerpc64-unknown-linux-gnuabielfv1-2.42-84/lib/ld64.so.1, for GNU/Linux 3.10.0, not stripped
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer-testing)> file /nix/store/6mr32jpr2s8a7g2c9hhvpvq6p7951ix6-fd-powerpc64-unknown-linux-gnuabielfv2-10.5.0/bin/fd
/nix/store/6mr32jpr2s8a7g2c9hhvpvq6p7951ix6-fd-powerpc64-unknown-linux-gnuabielfv2-10.5.0/bin/fd: ELF 64-bit MSB pie executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/78lvs5hjgsx0hh0gv42p93v5xrim2n00-glibc-powerpc64-unknown-linux-gnuabielfv2-2.42-84/lib/ld64.so.2, for GNU/Linux 3.10.0, not stripped
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer-testing)> file /nix/store/rjh7dpvaxanfpkb3h6xcv5d4n8wx31b3-fd-powerpc64-unknown-linux-musl-10.5.0/bin/fd
/nix/store/rjh7dpvaxanfpkb3h6xcv5d4n8wx31b3-fd-powerpc64-unknown-linux-musl-10.5.0/bin/fd: ELF 64-bit MSB pie executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/zjrl0qa65qly3mb1jpi2k8w01bv5hq34-musl-powerpc64-unknown-linux-musl-1.2.6/lib/ld-musl-powerpc64.so.1, not stripped
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer-testing)> /nix/store/pvsmsnp5ghwvv6mfcac5lcmakk5wqnrq-fd-powerpc64-unknown-linux-gnuabielfv1-10.5.0/bin/fd 'lomiri\.nix' nixos/tests/
nixos/tests/lomiri.nix
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer-testing)> /nix/store/6mr32jpr2s8a7g2c9hhvpvq6p7951ix6-fd-powerpc64-unknown-linux-gnuabielfv2-10.5.0/bin/fd 'lomiri\.nix' nixos/tests/
nixos/tests/lomiri.nix
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer-testing)> /nix/store/rjh7dpvaxanfpkb3h6xcv5d4n8wx31b3-fd-powerpc64-unknown-linux-musl-10.5.0/bin/fd 'lomiri\.nix' nixos/tests/
nixos/tests/lomiri.nix
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux (`pkgsCross.ppc64-elfv1.fd`, `pkgsCross.ppc64-elfv2.fd`, `pkgsCross.ppc64-musl.fd`)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493084
base-commit: 3e1e3941624fe9871e443f44c1e3fbf2002b7883
