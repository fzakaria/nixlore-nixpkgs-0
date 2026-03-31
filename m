From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase91: init at 0.3.2
Date: Tue, 31 Mar 2026 19:44:16 +0000
Message-ID: <504526.c4165035207@nixpkgs.nixlore.dev>
In-Reply-To: <504526@nixpkgs.nixlore.dev>
References: <504526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504526#issuecomment-4165035207
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Sigmanificient , thanks for the review! Here's what I've addressed:

- Switched to finalAttrs pattern
- Removed pythonOlder/disabled guard
- Used tag instead of rev
- Fixed the build failure: the Cargo workspace root is rust/ (not the repo root), so Cargo.lock lives at rust/Cargo.lock. Setting sourceRoot = "${finalAttrs.src.name}/rust" makes cargoSetupHook find it correctly. buildAndTestSubdir = "base91" then points maturin at the right sub-crate.
- Dropped cargo/rustc from inputs (redundant with maturinBuildHook)
- Added entry to python-packages.nix
- Bumped to 0.2.2
- Added LICENSE-MIT and LICENSE-BSD-3-Clause at the upstream repo root so GitHub detects both licenses. The repo uses the REUSE layout (LICENSES/ directory) which GitHub doesn't display in the sidebar, hence the two root-level files.

Regarding smoke tests: src/test/test.sh tests the C CLI binaries (b91enc/b91dec), not the Python package. The Rust test suite (including reference-vector tests against the C implementation) already runs as part of the maturin build via cargo test.
