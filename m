From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Fri, 26 Sep 2025 09:31:25 +0000
Message-ID: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## TL;DR

* Fixed LÖVE 11.5 segfaults on macOS
* Converted from autotools to CMake
* Proper RPATH and library installation
* Full GUI and console functionality verified

## Problem

Previous attempts (PR #444969) got LÖVE building on macOS, but it would crash at runtime. The executable expected `@rpath/libliblove.dylib` but couldn't find it, causing segfaults.

## Solution

Convert to CMake build system with proper Darwin support:

* **RPATH Configuration**: `@loader_path/../lib` setup
* **Manual Installation**: Install shared library with correct filename
* **Apple Framework Linking**: Cocoa, OpenGL, IOKit, CoreVideo
* **Cross-platform**: Linux RPATH `$ORIGIN/../lib`

**CMake**  
Tested minimal autotools patches but they failed:

* Autotools creates `liblove.so` as MH_BUNDLE instead of MH_DYLIB on Darwin
* libtool can't be easily patched for proper dylib creation
* CMake has native macOS RPATH and framework support

**Testing**

* Build succeeds on aarch64-darwin
* `love --version` works
* Console and GUI applications run without segfaults
* Library linking verified with `otool -l`

## Related

Follow-up to PR #444969 which added Darwin platform support but left runtime issues unresolved.

**Note**: This PR replaces #446199 which had merge conflicts due to nixpkgs restructuring. This version is based on the latest upstream master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446288
base-commit: 2d19c6514620a5477b8ec6363176304f776abed7
