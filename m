From: "zachthieme" <zachthieme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add grove, tick, pike-md, and wen packages
Date: Mon, 06 Apr 2026 03:30:23 +0000
Message-ID: <507161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add four new Go CLI tools by [@zachthieme](https://github.com/zachthieme):

- **grove** (v0.13.0) — Interactive web-based org chart planner with CSV/XLSX import and drag-and-drop editing. Go backend with embedded React frontend via `go:embed`.
- **tick** (v0.1.1) — Terminal dashboard showing nightly host upgrade quota to hit a deadline. Bubble Tea TUI.
- **pike-md** (v1.8.1) — Task extraction tool that scans markdown files for checkboxes and tagged items. Named `pike-md` to avoid conflict with the existing `pike` (Pike programming language) package.
- **wen** (v1.10.0) — Natural language date parser and interactive terminal calendar.

All four are MIT-licensed, build with `buildGoModule`, and have been verified to build and run successfully.

## Build verification

All packages tested locally:

```
$ nix-build -A tick && result/bin/tick --version
tick v0.1.1

$ nix-build -A pike-md && result/bin/pike-md --version
pike v1.8.1

$ nix-build -A wen && result/bin/wen --version
wen dev

$ nix-build -A grove && result/bin/grove --version
grove version dev
```

## Checklist

- [x] Builds on x86_64-linux
- [x] All Go tests pass during build
- [x] `meta.license` set to MIT
- [x] `meta.mainProgram` set
- [x] Uses `pkgs/by-name/` convention
- [x] `pike-md` avoids name conflict with existing `pike` package

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507161
base-commit: 8f6fb34593166a4ff42229c61d6bf4d143cf6ce6
