From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kexec-tools: fix build with LLVM linker
Date: Sat, 11 Oct 2025 15:08:15 +0000
Message-ID: <451026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451026
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Backports upstream fix for kexec-tools failing to build with newer LLVM linkers.

## Problem

The kexec_test target was failing to link with ld.lld:
```
x86_64-unknown-linux-gnu-ld.lld: error: section '.text' address (0x10000) is smaller than image base (0x400000); specify --image-base
```

Newer versions of ld.lld use a default image base of 0x400000, but kexec_test needs sections placed at 0x10000.

## Solution

Backports upstream commit [efb97b509b1a](https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/commit/?id=efb97b509b1a43fce8fe150135cf8167aa0db440) by Khem Raj, which provides a linker script that:
- Sets the image base to 0x10000
- Explicitly orders sections to avoid overlaps with .note.gnu.property
- Works with both ld.bfd and LLD 21+

This fix will be included in the upcoming kexec-tools 2.0.32 release.

Fixes #450670

## Testing

Built successfully on x86_64-linux with LLVM toolchain.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451026
base-commit: ee8528b3b7343f42335738845b1127736e31df98
