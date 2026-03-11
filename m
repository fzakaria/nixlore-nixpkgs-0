From: "roquess" <roquess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] turingdb: init at 1.22
Date: Wed, 11 Mar 2026 02:57:59 +0000
Message-ID: <498707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498707
X-GitHub-Login: roquess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### turingdb: init at 1.22

This PR packages **TuringDB 1.22**, a high-performance in-memory column-oriented graph database written in C++.
It builds the database against system libraries in nixpkgs and enables the upstream `NIX_BUILD` CMake option intended for Nix-based builds.

#### Background

This work follows the investigation and packaging discussion in the earlier nixpkgs PRs:

* https://github.com/NixOS/nixpkgs/pull/485369
* https://github.com/NixOS/nixpkgs/pull/485413

Those PRs clarified several upstream build requirements and dependency changes for recent TuringDB versions.
In particular:

* **`boost` and `aws-sdk-cpp` are no longer required** (confirmed upstream by the TuringDB maintainers).
* TuringDB provides a `NIX_BUILD=true` flag that disables vendored dependency builds and allows using system libraries.
* The project vendors several dependencies via git submodules; these are fetched but system libraries are preferred.

This PR implements a clean Nix-native build based on those findings.

#### minio-cpp dependency

TuringDB provides S3 functionality (`CONNECT`, `PUSH`, `PULL`) through a **fork of `minio-cpp`** included as a git submodule (`external/minio-cpp`).

For packaging purposes, this PR builds **upstream `minio-cpp` (0.3.0)** as a separate derivation and links TuringDB against it.

Some small adjustments were required because upstream `minio-cpp` expects the vcpkg-style CMake targets:

* `unofficial-curlpp`
* `unofficial-inih`

These were replaced with `pkg-config` lookups for the nixpkgs-provided `curlpp` and `inih` packages.

If upstream TuringDB later requires the exact forked submodule revision instead of the upstream SDK, the `minio-cpp` derivation can easily be retargeted to that commit.

#### Build notes

Key build details:

* Uses the upstream `NIX_BUILD=true` flag to prevent vendored dependency builds.
* Links against system libraries (`curl`, `curlpp`, `faiss`, `openblas`, `openssl`, `pugixml`, `inih`, `zlib`, `nlohmann_json`).
* Extracts the git commit timestamp during fetch to satisfy `DumpConfig.h` version stamping.
* Tests are disabled because they require a running server and network access (not compatible with the Nix sandbox).

#### Platform notes

Currently enabled platforms:

* `x86_64-linux`
* `aarch64-darwin`

On Darwin, LLVM 20 is used because Apple Clang's OpenMP implementation is insufficient for the features used by TuringDB.

#### License (unfree)

TuringDB is distributed under the **Business Source License 1.1 (BSL-1.1)**.

Although the source code is publicly available, BSL is **not considered a free software license under nixpkgs policy** because it imposes usage restrictions until a future change date. For that reason the package must be marked **unfree** in nixpkgs.

Users will need to enable unfree packages in their Nix configuration to install it.

#### Maintainers

Added maintainers:

* @cyrusknopf (upstream developer)
* @drupol
* @roquess

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498707
base-commit: dd6722c0d52a87c28b4076faccd82476c4e6d39d
