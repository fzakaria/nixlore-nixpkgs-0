From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Wed, 28 Jan 2026 17:12:33 +0000
Message-ID: <484792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issues encountered so far:

- Broken standalone clang build due to emissary changes
  - Worked around version in ROCm repo as it differs from the one that will be upstreamed, reviewed upstream PR llvm/llvm-project#175265 to try to make sure it doesn't cause standalone build issues
- ~~Missing tags for some repos~~
  - [x] rocMLIR https://github.com/ROCm/rocMLIR/issues/2218
  - [x] rocsolver
  - [x] hipsolver
- Backported fix for loop unrolling perf issues https://github.com/ROCm/rocm-systems/issues/2865 https://github.com/ROCm/llvm-project/pull/1349

Eval diff

5f83595ff1ea (+0    -0    ~79  ) rocmPackages.llvm: use clang config file instead of deprecated GCC_INSTALL_PREFIX
691e49259092 (+0    -0    ~92  ) rocmPackages: 7.1.1 -> 7.2.0
331070f87dcc (+0    -0    ~82  ) rocmPackages.llvm: revert loop unrolling pessimisation
3376d1efb517 (+0    -0    ~0   ) rocmPackages.miopen: add updateScript for DVC S3 kdb files
3bc0e6a4c5fc (+0    -0    ~0   ) rocmPackages: sha256 = -> hash =

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484792
base-commit: e5de12531e9cdfcac2da5573c91c97b3188a5160
