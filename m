From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Fix building for powerpc64[le]-linux
Date: Thu, 12 Nov 2026 21:56:51 +0000
Message-ID: <587397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587397
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build inside of `$dev`, so architectures with uncompressed `vmlinux` as their build target (e.g. powerpc64[le]-linux) need to be *perfectly free* of debug information, otherwise we get a cyclic dependency between outputs.

This ports some things from x86/riscv archs to powerpc, to get debuginfo-free purgatory & vDSOs.

---

Fixes the FTBFS I found in https://github.com/NixOS/nixpkgs/pull/571142#issuecomment-6772530951 (which was part of #549372). Testable via:
- `pkgsCross.powernv.{linux,linux_latest,linux_testing}` (powerpc64le-linux), or
- `pkgsCross.ppc64-{elfv1,elfv2,musl}.{linux_latest,linux_testing}` (powerpc64-linux, `pkgsCross.ppc64-*.linux` fails for [other reasons](https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-6899571873)).

Assuming we don't want to revert #571142, this should fix at least POWER. I don't want to go anywhere near upstream though, so *I* won't be submitting this to them. :/

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  Everything I do is 100% Human :green_heart:, `#NoAI`
- Built on platform:
  - [x] x86_64-linux
    (didn't expect any differences there, but checked nonetheless: `linux`, `linux_latest`, `linux_testing` build)
  - [ ] aarch64-linux
  - [x] powerpc64-linux
    (`linux_latest` [version 7.2.11 on the base that i'm testing from] builds & boots fine on hardware)
  - [x] powerpc64le-linux
    (`pkgsCross.powernv.linuxKernel.kernels.linux_6_1`, `pkgsCross.powernv.linuxKernel.kernels.linux_6_6`, `pkgsCross.powernv.linux`, `pkgsCross.powernv.linux_latest`, `pkgsCross.powernv.linux_testing` build)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587397
base-commit: b1f88cb87a5e9ad86b422276970e090fd6bb3871
