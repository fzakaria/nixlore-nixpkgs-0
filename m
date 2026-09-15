From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llvmPackages.clang-tools: fix wrapper bash-isms
Date: Tue, 15 Sep 2026 00:32:39 +0000
Message-ID: <563390.patch.599afc857d23@nixpkgs.nixlore.dev>
In-Reply-To: <563390@nixpkgs.nixlore.dev>
References: <563390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563390/commits/599afc857d23730af95a916fb78eaeb1b572eab9
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if /bin/sh is bash, it will run in POSIX-compatible mode. The
arithmetic evaluation, used namely with `while (( $# )); do`, is not
part of POSIX.

A minimal reproducer with a project that generally ought to pass
clang-tidy checking may look like so:

```nix
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.fwupd.overrideAttrs (
  final: prev: {
    nativeBuildInputs = prev.nativeBuildInputs ++ [ pkgs.clang-tools ];
    preCheck = ''
      ninja clang-tidy
    '';
  }
)
```

Before, you may see many errors about missing headers and some lines
that suspiciously look like bash errors.

```
fwupd> >>> /nix/store/gf6qdh329rc8lbby710r9rzhwqkkgv3h-clang-tools-21.1.8/bin/clang-tidy --use-color -quiet -p /build/source/build /build/source/plugins/uf2/fu-self-test.c
fwupd> /nix/store/gf6qdh329rc8lbby710r9rzhwqkkgv3h-clang-tools-21.1.8/bin/clang-tidy: line 5: 129: not found
fwupd> /nix/store/gf6qdh329rc8lbby710r9rzhwqkkgv3h-clang-tools-21.1.8/bin/clang-tidy: line 23: 129: not found
fwupd> 276 warnings and 1 error generated.
fwupd> Error while processing /build/source/plugins/uf2/fu-self-test.c.
fwupd> /nix/store/dm7fg33sqnjxkwdpirnnbnx7wyi89m82-glib-2.88.3-dev/include/glib-2.0/glib/gtypes.h:41:10: error: 'time.h' file not found [clang-diagnostic-error]
fwupd>    41 | #include <time.h>
fwupd>       |          ^~~~~~~~
```

With this change, these clang-tidy errors no longer appear.
---
 pkgs/development/compilers/llvm/common/clang-tools/default.nix | 3 +++
 pkgs/development/compilers/llvm/common/clang-tools/wrapper     | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
index 91daa95d07cf..c113dc36baa5 100644
--- a/pkgs/development/compilers/llvm/common/clang-tools/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   runCommand,
   writeText,
+  bash,
   clang-unwrapped,
   clang,
   libcxxClang,
@@ -20,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  buildInputs = [ bash ];
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
index 6601d6875f8e..247d858b9488 100755
--- a/pkgs/development/compilers/llvm/common/clang-tools/wrapper
+++ b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/usr/bin/env bash
 
 buildcpath() {
   local path after
