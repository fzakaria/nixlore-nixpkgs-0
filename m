From: "auscaster" <auscaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] runx: init at 0.10.2
Date: Thu, 08 Oct 2026 10:05:45 +0000
Message-ID: <571670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571670
X-GitHub-Login: auscaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages the Runx CLI 0.10.2, built from the `cli-v0.10.2` source tag. The derivation builds the `runx` CLI and the `runx-js-worker` it runs JavaScript skills through, runs both crates' tests, and its install check runs an installed JavaScript skill and requires a sealed result.

This replaces the prebuilt-archive `runx-bin` 0.9.1 package this PR first proposed.

Four `runx-cli` integration tests are skipped. They give their fixture programs `/usr/bin:/bin` as `PATH`, which the build sandbox does not have. Upstream fixed them in runxhq/runx@b81306d4, so the skips can go with the next release.

Tested against nixpkgs-unstable (rustc 1.98.1):
- aarch64-linux, native and sandboxed: `nix-build` with the tests and the install check passes, and `nixfmt --check` passes.
- x86_64-linux: built only under emulation on an aarch64 host. There, two integration tests that talk to a loopback HTTP fixture failed; both pass on native aarch64-linux above and on upstream's native x86_64-linux CI.
- darwin: not built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571670
base-commit: 22cba9fef3c5b48a23cc50c274563a701d3ecdff
