From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] haskellPackages: don't separate flags with whitespace
Date: Tue, 24 Nov 2026 13:25:06 +0000
Message-ID: <592570.patch.4c84a5d545dd@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/4c84a5d545ddeba53083d18152f3835bcb26fc08
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some places misused appendConfigureFlag to pass two flags at once.
---
 .../haskell-modules/lib/compose.nix           | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 372a9417906a..a29cc39906d3 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -393,12 +393,18 @@ rec {
   */
   enableDWARFDebugging =
     drv:
-    # -g: enables debugging symbols
-    # --disable-*-stripping: tell GHC not to strip resulting binaries
-    # dontStrip: see above
-    appendConfigureFlag "--ghc-options=-g --disable-executable-stripping --disable-library-stripping" (
-      dontStrip drv
-    );
+    appendConfigureFlags
+      [
+        # -g: enables debugging symbols
+        "--ghc-options=-g"
+        # --disable-*-stripping: tell GHC not to strip resulting binaries
+        "--disable-executable-stripping"
+        "--disable-library-stripping"
+      ]
+      (
+        # see dontStrip docs above
+        dontStrip drv
+      );
 
   /*
     Create a source distribution tarball like those found on hackage,
@@ -449,7 +455,11 @@ rec {
     Use the gold linker. It is a linker for ELF that is designed
     "to run as fast as possible on modern systems"
   */
-  linkWithGold = appendConfigureFlag "--ghc-option=-optl-fuse-ld=gold --ld-option=-fuse-ld=gold --with-ld=ld.gold";
+  linkWithGold = appendConfigureFlags [
+    "--ghc-option=-optl-fuse-ld=gold"
+    "--ld-option=-fuse-ld=gold"
+    "--with-ld=ld.gold"
+  ];
 
   /*
     link executables statically against haskell libs to reduce
@@ -502,7 +512,10 @@ rec {
     Turn on most of the compiler warnings and fail the build if any
     of them occur.
   */
-  failOnAllWarnings = appendConfigureFlag "--ghc-option=-Wall --ghc-option=-Werror";
+  failOnAllWarnings = appendConfigureFlags [
+    "--ghc-option=-Wall"
+    "--ghc-option=-Werror"
+  ];
 
   /*
     Add a post-build check to verify that dependencies declared in
