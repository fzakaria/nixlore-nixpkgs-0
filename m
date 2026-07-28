From: "davide-grheco" <davide-grheco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gromacs: select more specific SIMD instruction sets
Date: Tue, 28 Jul 2026 10:26:10 +0000
Message-ID: <546617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546617
X-GitHub-Login: davide-grheco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gromacs was always defaulting to SSE4.1 SIMD on x86_64 architectures. Added the detection of systems supporting AVX_512, AVX2_256 and AVX_256 using hostplatform.avx512Support, etc.
This pattern is already present in ELPA:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/el/elpa/package.nix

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546617
base-commit: b7a3820e9ee222085c654bb4a0aee7ecccdd26ea
