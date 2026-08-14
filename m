From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] sbt-with-scala-native: wrap sbtn as well
Date: Fri, 14 Aug 2026 21:12:04 +0000
Message-ID: <552788.patch.94418ccbb397@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/94418ccbb397c7a652ca28483eff100a70fcf8da
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A --client session went without CLANG_PATH, CPATH and LIBRARY_PATH. The
guard is there because sbtn is absent on platforms upstream ships no
native client for.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../sb/sbt-with-scala-native/package.nix      | 50 +++++++++++--------
 1 file changed, 28 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sb/sbt-with-scala-native/package.nix b/pkgs/by-name/sb/sbt-with-scala-native/package.nix
index 03174906097e..51487af79ffb 100644
--- a/pkgs/by-name/sb/sbt-with-scala-native/package.nix
+++ b/pkgs/by-name/sb/sbt-with-scala-native/package.nix
@@ -12,29 +12,35 @@
 sbt.overrideAttrs (previousAttrs: {
   nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ makeWrapper ];
 
+  # sbtn is absent on platforms upstream ships no native client for, and a
+  # --client session needs the same toolchain as the launcher.
   postFixup = (previousAttrs.postFixup or "") + ''
-    wrapProgram $out/bin/sbt \
-      --set CLANG_PATH      "${llvmPackages.clang}/bin/clang" \
-      --set CLANGPP_PATH    "${llvmPackages.clang}/bin/clang" \
-      --set CPATH           "${
-        lib.makeSearchPathOutput "dev" "include" [
-          re2
-          zlib
-          boehmgc
-          libunwind
-          llvmPackages.libcxx
-        ]
-      }/c++/v1" \
-      --set LIBRARY_PATH    "${
-        lib.makeLibraryPath [
-          re2
-          zlib
-          boehmgc
-          libunwind
-          llvmPackages.libcxx
-        ]
-      }" \
-      --set NIX_CFLAGS_LINK "-lc++"
+    for program in sbt sbtn; do
+      [ -e "$out/bin/$program" ] || continue
+
+      wrapProgram "$out/bin/$program" \
+        --set CLANG_PATH      "${llvmPackages.clang}/bin/clang" \
+        --set CLANGPP_PATH    "${llvmPackages.clang}/bin/clang" \
+        --set CPATH           "${
+          lib.makeSearchPathOutput "dev" "include" [
+            re2
+            zlib
+            boehmgc
+            libunwind
+            llvmPackages.libcxx
+          ]
+        }/c++/v1" \
+        --set LIBRARY_PATH    "${
+          lib.makeLibraryPath [
+            re2
+            zlib
+            boehmgc
+            libunwind
+            llvmPackages.libcxx
+          ]
+        }" \
+        --set NIX_CFLAGS_LINK "-lc++"
+    done
   '';
 
   meta = previousAttrs.meta // {
