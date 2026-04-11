From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remarkable-toolchain: fix noBrokenSymlinks check
Date: Sat, 11 Apr 2026 23:13:30 +0000
Message-ID: <509121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509121
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- The extracted sysroot contains symlinks pointing to paths only valid on the target device (e.g. `/var/lock` -> `/run/lock`)
- These dangling symlinks are expected for a cross-compilation toolchain
- Skip the broken symlinks check with `dontCheckForBrokenSymlinks`

## Test plan
- [x] `nix-build -A remarkable-toolchain` on x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509121
base-commit: 275e386fcbc642bcbe439ce48c67afbad8fefe40
