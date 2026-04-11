From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] miranda: use gcc14Stdenv to fix build
Date: Sat, 11 Apr 2026 23:13:21 +0000
Message-ID: <509118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509118
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- GCC 15 defaults to C23 which rejects K&R-style C code
- Using `-std=gnu17` avoids C23 issues but triggers an internal compiler error (SSA corruption) at `-O2`
- Switch to `gcc14Stdenv` to avoid both issues

## Test plan
- [x] `nix-build -A miranda` on x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509118
base-commit: 275e386fcbc642bcbe439ce48c67afbad8fefe40
