From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frotz: 2.54 -> 2.55
Date: Mon, 09 Feb 2026 05:56:03 +0000
Message-ID: <488606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488606
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump frotz from 2.54 to 2.55
- Replace broken `fetchpatch` (MacPorts patch) with inline `postPatch`: upstream 2.55 restructured `src/sdl/Makefile` removing the `CC = gcc` line, so the third hunk no longer applies. The two still-relevant fixes (commenting out debug flags, removing Homebrew-specific code) are now applied directly.

## Test plan
- [x] `nix-build -A frotz` succeeds
- [x] `frotz` outputs `FROTZ V2.55 - Curses interface. Audio output enabled.`
- [x] `nixfmt` passes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488606
base-commit: 5cabe47f14e75f8ffea410d17108f87c07c1e700
