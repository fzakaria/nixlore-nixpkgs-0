From: "daef" <daef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Fri, 10 Apr 2026 16:25:50 +0000
Message-ID: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671
X-GitHub-Login: daef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Blender 5.1.0 segfaults on startup with EGL errors followed by a crash in LLVM. Probably because two incompatible LLVM versions are loaded simultaneously:

- `llvm-21.1.8` (linked by blender directly)
- `llvm-19.1.7` (pulled in via `openshadinglanguage-1.15.1.0`)

The crash occurs when clang-19's `TargetLibraryAnalysis::run` is called with LLVM 21 data structures, causing an ABI mismatch.

## Steps to reproduce
```
nix run nixpkgs#blender
```
## Error output
```
libEGL warning: pci id for fd 16: 10de:2191, driver (null)
libEGL warning: egl: failed to create dri2 screen
EGL Error (0x3009): EGL_BAD_MATCH: Arguments are inconsistent
Writing: /tmp/blender.crash.txt
[1] segmentation fault (core dumped) blender
```
## Crash backtrace (relevant frames)
```
llvm-19.1.7-lib/lib/libLLVM.so.19.1(+0x10266a0)
llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZNK4llvm13AttributeList9hasFnAttrENS_9StringRefE+0x62)
clang-19.1.7-lib/lib/libclang-cpp.so.19.1(+0x235bc64)
llvm-21.1.8-lib/lib/libLLVM.so.21.1(...)
```
## Dependency chain
```
$ nix why-depends nixpkgs#blender <llvm-19.1.7-lib store path>
blender-5.1.0
└───openshadinglanguage-1.15.1.0
    └───llvm-19.1.7-lib
```
## Expected behavior

`openshadinglanguage` should be built against the same LLVM version as blender (LLVM 21), or blender should pin OSL to a compatible LLVM.

## System information

- nixpkgs: unstable (rev `4c1018d`)
- GPU: NVIDIA RTX 3080 Ti (`10de:2191`)
- Driver: nvidia open kernel module
- NixOS with sway/Wayland
- nixpkgs: nixos/nixpkgs @ nixos-unstable, rev 4c1018dae018162ec878d42fec712642d214fdfa (2026-04-07)

[blender.crash.txt](https://github.com/user-attachments/files/26635390/blender.crash.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508671
