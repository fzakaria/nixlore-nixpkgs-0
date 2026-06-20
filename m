From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sat, 20 Jun 2026 14:21:59 +0000
Message-ID: <533625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ByteRover CLI (brv) gives AI coding agents persistent memory.
It lets developers curate project knowledge into a context tree, query it with agentic search, sync to the cloud, and share it across tools and teammates.

**Type**: Prebuilt binary (statically linked, distributed via GCS).

**Why not source build?**

The npm package `@campfirein/byterover-packages` is listed as a `bundleDependency`
and also as a git submodule (`packages/byterover-packages/`).
This repository is **not publicly accessible** (GitHub returns 404).
Since it is required at `npm ci` time, source builds cannot succeed.

This falls under the nixpkgs policy exception for "distribution restrictions
preclude source builds" — upstream distributes this binary as the only viable
installation method.

**Verification**:
- `passthru.tests.version` checks `brv --version` output contains `3.16.1`
- `nixpkgs-vet` passes all CI checks

**Supported platforms**: `x86_64-linux`, `aarch64-linux`

**License**: Elastic License 2.0 (unfree, requires `allowUnfree = true`)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533625
base-commit: e5fce2c8934b4f890746204316b6a379e9d37e54
