From: "ryoppippi" <ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: don't set -fno-omit-frame-pointer on AVR
Date: Mon, 09 Nov 2026 15:45:51 +0000
Message-ID: <585537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585537
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #399014 the cc-wrapper forces `-fno-omit-frame-pointer` on every target except x86_32 and s390. On AVR this makes functions keep the Y register pair (one of only three pointer registers) as a frame pointer. That costs code size on chips with a few KiB of flash, and there is no unwinder or profiler on these microcontrollers to make use of it. This skips AVR the same way s390 was skipped in #428446.

Fixes #585479, which has a minimal reproduction: https://github.com/ryoppippi-bug-repro/nixpkgs-avr-gcc-frame-pointer

Results:

- With this change, `pkgsCross.avr.buildPackages.gcc`'s `nix-support/cc-cflags-before` is empty, and the reproduction's `repro` output is 130 bytes, the same as `baseline` (`-fomit-frame-pointer`). Before the change it was 142 bytes.
- A QMK keyboard firmware for an ATmega32u4 shrinks from 17,076 to 16,142 bytes.

Rebuilds: only the AVR cross toolchain changes. AVR's gcc is rebuilt too, because avr-libc is built with the stage-1 wrapper. I evaluated `stdenv.cc` for x86_64-linux and aarch64-darwin, and the wrappers for `pkgsCross.aarch64-multiplatform`, `pkgsCross.riscv64` and `pkgsCross.arm-embedded`; all keep the same `.drv` paths.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

### Use of automation

The change, the commit message, this description and the measurements were produced with Claude Code (Claude Opus 5.5, `claude-opus-5-5`); the commit carries an `Assisted-by:` trailer. The build was tested on a copy of nixos-unstable `f4a03c008967` with the same diff applied, because avr-gcc on that revision is in the binary cache. The drv-path comparison above was done with `nix eval` on this branch.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585537
base-commit: 2b27cba01eb0a761e9ab1c91aed65ad857c0249d
