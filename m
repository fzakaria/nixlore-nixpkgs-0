From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openssl: fix mingw + llvm builds
Date: Tue, 13 Oct 2026 15:51:09 +0000
Message-ID: <573638.patch.c3ca9b0d61a2@nixpkgs.nixlore.dev>
In-Reply-To: <573638@nixpkgs.nixlore.dev>
References: <573638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573638/commits/c3ca9b0d61a2d482fac6fe5ffb4e7364158ca35b
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in openssl 3.6 and later, support for targeting mingw builds
for Windows on Arm was introduced. Add support for targeting that
configure setting when appropriate.

The ucrtAarch64 cross toolchain is LLVM-based, so aarch64-w64-mingw32-windres is a symlink to llvm-rc. In windres mode, llvm-rc finds a preprocessor by resolving its own real path (the llvm package’s bin/, where there’s no clang) and then falling back to searching PATH for an unprefixed clang. That finds the unwrapped clang-21.1.8/bin/clang, which has no mingw-w64 include paths — hence winver.h missing. It never tries aarch64-w64-mingw32-clang on PATH.

This fixes the issue here at the presenting location. A more proper fix
ought to modify the binutils wrapper for LLVM to understand MinGW paths.
However, doing so would introduce a much more fundamental and risky
change to the pipeline possibly necessitating a rebuild of a huge number of
packages. This fix is preferred, for the time being, to address the
fundamental issue.
---
 pkgs/development/libraries/openssl/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 83f8bc57ee5a..3018f0c415ff 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -161,7 +161,7 @@ let
             else
               "./Configure BSD-generic${toString stdenv.hostPlatform.parsed.cpu.bits}"
           else if stdenv.hostPlatform.isMinGW then
-            "./Configure mingw${
+            "./Configure mingw${lib.optionalString stdenv.hostPlatform.isAarch64 "arm"}${
               lib.optionalString (stdenv.hostPlatform.parsed.cpu.bits != 32) (
                 toString stdenv.hostPlatform.parsed.cpu.bits
               )
@@ -251,6 +251,13 @@ let
         # conflicting flags.
         "CFLAGS=-march=${stdenv.hostPlatform.gcc.arch}"
       ]
+      # llvm-rc (acting as windres) searches PATH for an unprefixed `clang` to
+      # preprocess .rc files, which finds the unwrapped compiler lacking the
+      # mingw-w64 include paths. Point it at the wrapped cross compiler instead.
+      ++ lib.optional (stdenv.hostPlatform.isMinGW && stdenv.cc.bintools.isLLVM) (
+        "RCFLAGS=--preprocessor=${stdenv.cc.targetPrefix}clang"
+        + " --preprocessor-arg=-E --preprocessor-arg=-xc --preprocessor-arg=-DRC_INVOKED"
+      )
       # tests are not being installed, it makes no sense
       # to build them if check is disabled, e.g. on cross.
       ++ lib.optional (!finalAttrs.finalPackage.doCheck) "disable-tests";
@@ -398,6 +405,10 @@ let
         ];
         platforms = lib.platforms.all;
         identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "openssl" finalAttrs.version;
+        # Windows on ARM support was added in 3.6 and not backported to the 3.5 LTS
+        broken = (
+          lib.versionOlder version "3.6" && stdenv.hostPlatform.isMinGW && stdenv.hostPlatform.isAarch64
+        );
       }
       // extraMeta;
     });
