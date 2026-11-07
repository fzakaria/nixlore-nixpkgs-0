From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ttsim: init at 1.16.0
Date: Sat, 07 Nov 2026 06:00:23 +0000
Message-ID: <584294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584294
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ttsim: https://github.com/tenstorrent/ttsim

A full-system simulator of Tenstorrent Wormhole and Blackhole accelerators (Apache-2.0), built from source. tt-metal loads it through `TT_METAL_SIMULATOR`, which makes Tenstorrent software testable on NixOS without a card.

- Installs one library per simulator configuration under upstream's release asset names (`libttsim_wh.so`, `libttsim_bh.so`, multi-chip `_x2`/`_x4`/`_x8`/`_x32`).
- `passthru.tests.pci-id` starts the Wormhole and Blackhole simulators through the libttsim C API and checks the PCI vendor and device ID each one reports.
- Upstream builds x86_64 with `-march=x86-64-v3`; I kept that, so x86_64 builds need an AVX2 CPU. Happy to strip it if reviewers prefer the generic baseline.
- The standalone riscv64 system simulator is left out, since it needs a guest image to do anything.
- Also adds me as a maintainer (separate commit).

Beyond this PR, I ran nixpkgs' `tt-metal` 0.79.0 against this simulator: its `add_2_integers_in_riscv` example builds, JIT-compiles its kernel and prints the right result on the simulated Wormhole. On Blackhole it stops with `check_tile_clock_on ... the tile's clock is off`, which matches ttsim 1.16.0's tightened Blackhole checks. A follow-up could add that as a `tt-metal` passthru test once Blackhole passes.

Assisted-by: Claude Code (claude-opus-5-5). The package, test and this description were written with it, then built and run locally.

`nixpkgs-review pr 584294` on x86_64-linux at 7cced33: 1 package built (`ttsim`). aarch64-linux is declared, as upstream supports it, but not built by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584294
base-commit: 11a69ecd225a081a44ed1950cd540e98ca47e6df
