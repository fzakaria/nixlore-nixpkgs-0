From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cmtk: fix build with cmake 4
Date: Mon, 09 Feb 2026 06:46:38 +0000
Message-ID: <488619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488619
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Fix cmtk build failure with cmake 4 (#445447)
- Remove `EXPORT_LIBRARY_DEPENDENCIES` call (removed in cmake 4, CMP0033) and its related install command. cmtk is a standalone tool, not consumed as a cmake dependency by other packages.
- Add `CMAKE_POLICY_VERSION_MINIMUM=3.5` to handle `cmake_minimum_required(VERSION 2.8.12)` in upstream CMakeLists.txt

This is a simpler alternative to draft PR #455098 which used a 267-line patch to modernize the export system. Since cmtk upstream is abandoned (last release 2016), removing the unused export is more appropriate than modernizing it.

Port of #445447

## Test plan
- [x] `nix-build -A cmtk` succeeds
- [x] `cmtk registration --help` works
- [x] All binaries present in output
- [x] `nixfmt` passes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488619
base-commit: ab851d8d2b726b5560a9e74e0ada869bd3291990
