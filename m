From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] love2d: add Darwin platform support
Date: Sun, 21 Sep 2025 13:41:00 +0000
Message-ID: <444969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444969
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR adds Darwin/macOS platform support to Love2D 11.x, addressing the long-standing issue where Love2D was not available on macOS through nixpkgs.

## Context

This PR addresses issue #369476 and replaces previous attempts:
- **PR #442769**: Had temporary .md files in git history (closed by maintainer request)
- **PR #443702**: Had merge conflicts and non-deterministic build issues (closed)
- **PR #444598**: Created on wrong repository (closed)

This implementation starts from a fresh upstream branch to avoid the issues encountered in previous attempts.

## Changes

### Platform Support
- Added Darwin to the platforms list in meta
- Updated buildInputs to conditionally use appropriate dependencies for each platform

### Darwin-Specific Fixes
- **Lua Implementation**: Use \`lua5_1\` instead of \`luajit\` on Darwin (per upstream recommendation)
- **Linking Issues**: Fix libtool to use \`-dynamiclib\` instead of \`-bundle\` for proper macOS dynamic library creation
- **macOS Function Calls**: Patch out macOS-specific function calls that cause build failures
- **Library Paths**: Add postFixup to correct dynamic library path references

### Build Configuration
- Conditional configureFlags for Lua backend selection
- Platform-specific buildInputs (X11/OpenGL only on Linux)
- Proper handling of Darwin vs Linux differences

## Testing

- ✅ **Build Success**: Love2D builds successfully on Darwin
- ✅ **Functionality**: Love2D runs and reports correct version
- ✅ **Code Formatting**: Applied \`nix fmt\` formatting
- ⚠️ **Non-deterministic Build**: Expected due to libtool script modification (known limitation)

## Known Limitations

The build is non-deterministic due to the libtool script modification required for Darwin support. This is a known limitation that affects the reproducibility of the build, but the package functions correctly.

## Related Issues

Fixes #369476

## Checklist

- [x] Tested on Darwin/macOS
- [x] Builds successfully
- [x] Code formatted with \`nix fmt\`
- [x] References related issue
- [x] Clean commit history from fresh upstream branch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444969
base-commit: 9eea06d8b663903f7eae7cdc05e80e32b9605d53
