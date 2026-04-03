From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.unsloth: 2026.3.8 -> 2026.4.1
Date: Fri, 03 Apr 2026 09:43:57 +0000
Message-ID: <506250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506250
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the Unsloth stack and fixes the failing CUDA passthru test for python313Packages.unsloth.

  Changes:

  - python3Packages.unsloth: 2026.3.8 -> 2026.4.1
      - Strip the AGPL-only CLI/Studio/grouped-GEMM parts from the packaged Apache 2.0 licensed library output
      - fix upstream's stale datasets version guard so the current nixpkgs datasets package works again
      - keep the CUDA qlora passthru test and verify it at runtime
  - python3Packages.unsloth-zoo: 2026.3.4 -> 2026.4.2
      - keep the circular-dependency patch so unsloth-zoo does not require unsloth at import time
      - add/keep a GPU smoke test because upstream import now touches torch.cuda
      - narrow dependency relaxations to the entries that are still needed
      - drop stale patch hunks and fix meta.license to lgpl3Plus
  - python3Packages.trl: 0.27.0 -> 0.24.0
      - align trl with the version range required by upstream unsloth and unsloth-zoo (trl>=0.18.2,!=0.19.0,<=0.24.0)
      - this removes the need to carry local unsloth/unsloth-zoo trl compatibility relaxations
      - keep the missing packaging and rich runtime dependencies
  - python3Packages.tyro: 1.0.10 -> 1.0.12
      - remove stale disabled tests and obsolete check-time deps

  Why this is needed:

  - the original unsloth CUDA passthru test was failing at runtime
  - trl 1.0.0 was outside the version range supported by upstream unsloth/unsloth-zoo and broke the qlora training test
  - upstream unsloth also carried an overbroad datasets guard that rejected the current nixpkgs package set even though the real runtime test succeeds

  Tested commands:

  - `nix-build -I nixpkgs=. --arg config '{ allowUnfree = true; cudaSupport = true; openclSupport = true; rocmSupport = false;}' -A python313Packages.tyro --max-jobs 1 --no-
    out-link`
  - `nix-build -I nixpkgs=. --arg config '{ allowUnfree = true; cudaSupport = true; openclSupport = true; rocmSupport = false;}' -A` python313Packages.trl`
  - `nix-build -I nixpkgs=. --arg config '{ allowUnfree = true; cudaSupport = true; openclSupport = true; rocmSupport = false;}' -A python313Packages.unsloth-zoo`
  - `nix-build -I nixpkgs=. --arg config '{ allowUnfree = true; cudaSupport = true; openclSupport = true; rocmSupport = false;}' -A python313Packages.unsloth-
    zoo.passthru.gpuCheck`

Unloth tests:
  - `nix-build -I nixpkgs=. --arg config '{ allowUnfree = true; cudaSupport = true; openclSupport = true; rocmSupport = false;}' --option allow-import-from-derivation false -A
    python313Packages.unsloth.tests.qlora-train-and-merge`
  - `./result/bin/tester-cuda`

  ## Things done

  - Built on platform:
      - [x] x86_64-linux
      - [ ] aarch64-linux
      - [ ] x86_64-darwin
      - [ ] aarch64-darwin
  - Tested, as applicable:
      - [ ] [NixOS tests] in [nixos/tests].
      - [x] [Package tests] at passthru.tests.
      - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [ ] Ran nixpkgs-review on this PR. See [nixpkgs-review usage].
  - [ ] Tested basic functionality of all binary files, usually in ./result/bin/.
  - Nixpkgs Release Notes
      - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
      - [ ] Module addition: when adding a new NixOS module.
      - [ ] Module update: when the change is significant.
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
    (https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
    intainers/README.md (https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506250
base-commit: 3b932f5c92a18fc60457c44fe8adaf0e2b2c3dd9
