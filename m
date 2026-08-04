From: "pauloaviana" <pauloaviana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] miracl-core: init at 0-unstable-2026-06-09
Date: Tue, 04 Aug 2026 19:08:43 +0000
Message-ID: <549260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549260
X-GitHub-Login: pauloaviana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds MIRACL Core, a multi-language cryptographic library (elliptic curves, pairings, RSA, and NIST post-quantum schemes ML-KEM/Kyber and ML-DSA/Dilithium) -- https://github.com/miracl/core.

Upstream has no tagged releases, so the package pins the latest commit as `0-unstable-2026-06-09` and wires `unstableGitUpdater` for automated bumps.

Packaging notes:

- **All curves/schemes are built** (`config64.py test`): the upstream test programs link against many different curves, so a curated subset would make the test suite unbuildable, and consumers select curves at link time by simply not referencing the others.
- **The check phase greps test output** in addition to exit codes: the upstream test programs print failure markers but exit 0 even on failure. Upstream plans to fix it, meanwhile grep is used as a reliable verdict.
- **`core.a` is installed as `libmiracl-core.a`** and headers are namespaced under `include/miracl/` because upstream's names (`core.h`, `big_*.h`) are too generic.
- **64-bit platforms only** `badPlatforms` excludes 32-bit. The packaged `config64.py` generates a 64-bit word-length configuration, so 32-bit hosts would need upstream's separate `config32.py` entry point.
- **`testmpin` is interactive** It reads PINs from stdin, the check phase drives it with a fixed PIN.

The upstream test suite (testecc, testeddsa, testmpin, testbls, testnhs, testdlthm, testkyber) runs in the derivation's `checkPhase`. This is a library-only package (static library + headers), basic functionality was additionally verified by compiling and running a minimal downstream C program against the output.

AI disclosure: The PR description was drafted with assistance from Claude (Opus 5). I reviewed and edited it before submission. Also, the `checkPhase` exit check logic + M-PIN was also assisted with by it.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package miracl-core`
Commit: `8ff27e853e4056fe4f29b32ac83fd30ae6fecf6a`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automated-and-ai-assisted-contributions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549260
base-commit: 10cc862776180151d383d301cdc0bcf7ecd8d28a
