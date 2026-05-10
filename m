From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xla: pin rules_go SDK metadata
Date: Sun, 10 May 2026 19:29:52 +0000
Message-ID: <518814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518814
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`xla.deps` included `external/go_sdk/versions.json`, which rules_go downloaded from the live Go release manifest while resolving gRPC's Go toolchain. That file changes whenever Go publishes a release, so the fixed-output deps tar hash could become stale without any nixpkgs or XLA source change.

Patch gRPC's `grpc_extra_deps.bzl` in the XLA source to call `go_download_sdk` with pinned SDK metadata for `go1.22.5.linux-amd64.tar.gz` instead of using `go_register_toolchains(version = "1.22.5")`, which performs the live manifest lookup.

The resulting deps tar no longer contains `external/go_sdk/versions.json`.

Fixes the hash instability issue identified in https://github.com/NixOS/nixpkgs/pull/517119#issuecomment-4415869175. cc @samestep @GaetanLepage 

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- For non-Linux: skipped
- Tested, as applicable:
  - [x] `nix-build --option builders "" -A xla.deps`
  - [x] `nix-build --option builders "" --check -A xla.deps`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518814
base-commit: aa5aa290e3f7d5d58ed9a9e6b45dcc652e2c2211
