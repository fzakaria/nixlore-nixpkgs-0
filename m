From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patchelf: fix tests with static stdenv
Date: Sat, 03 Oct 2026 02:08:26 +0000
Message-ID: <569641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569641
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static stdenv injects `-static` through `NIX_CFLAGS_LINK`, but
patchelf's test suite builds shared libraries that are later modified by
the tests. This makes the check phase fail while linking those fixtures.

Clear `NIX_CFLAGS_LINK` only during `checkPhase`, and only when using a
static host platform that the build platform can execute. The installed
patchelf executable remains statically linked, while the normal native
derivation is unchanged.

Testing:

- Reproduced the stock failure on x86_64-linux and native aarch64-linux.
- Built `pkgsStatic.patchelf` on x86_64-linux: 46/46 tests passed.
- Built the equivalent fix on a native aarch64-linux runner: 46/46 tests passed.
- Verified both binaries are statically linked and report patchelf 0.15.2.
- Verified the regular `pkgs.patchelf` derivation path is unchanged.
- Ran standard `nixpkgs-review`.
- Ran `nixpkgs-review --pkgs=pkgsStatic --package patchelf`; one package built.

ARM validation:
https://github.com/curoky/standalone-binaries/actions/runs/37087741369

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

Automation disclosure: This pull request description was drafted with
assistance from TraeCode (GPT-5) and manually reviewed by the
contributor before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569641
base-commit: 86b713c6f31378300e43d6e07455f1a5dcd43ed1
