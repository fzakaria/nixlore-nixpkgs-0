From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rustPlatform.importCargoLock` errors out with HTTP 403 error
Date: Wed, 27 May 2026 19:40:04 +0000
Message-ID: <524979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524979
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust package builds using `fetchCargoVendor` have started failing intermittently with HTTP 403 responses when downloading crate tarballs from `https://crates.io/api/v1/crates/<name>/<version>/download`. The failures are not caused by any recent change in nixpkgs, they're triggered server-side by crates.io, which has begun blocklisting specific `python-requests/<version>` User-Agent strings.

This was fixed for `fetchCargoDeps` in https://github.com/NixOS/nixpkgs/pull/512735, but `importCargoLock` is a separate fetcher that is still affected by this issue. Currently, this affects 106 packages out of all 2759 Rust packages (3.84%)

See also the upstream issue https://github.com/rust-lang/crates.io/issues/13482

CC @emilazy @andresilva

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524979
