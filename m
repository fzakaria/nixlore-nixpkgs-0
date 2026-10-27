From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensplat: add pkg-config for ROCm 10
Date: Tue, 27 Oct 2026 04:25:12 +0000
Message-ID: <579511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579511
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- With ROCm 10, rocm-smi's config.cmake runs `pkg_check_modules(libdrm)`, so opensplat needs pkg-config
- libdrm itself comes through `torch.cxxdev` after the switch (#579527)
- Also drops a duplicated rocsolver input
- Harmless on 7.2.4; rebuilds `pkgsRocm.opensplat` only

### Known failure, not from this PR
- `opensplat` has been broken on master in every variant since torch 2.14.1 (2026-10-22)
- OpenSplat 1.1.4 builds as C++17; torch's headers (2.14.1 and later) require C++20
- OpenSplat 1.1.5 fixes it (#553190)
- This PR's change is in configure, which passes with ROCm 10.1

### Testing
- nixpkgs-review: `opensplatWithRocm` fails with the C++20 error above

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579511
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
