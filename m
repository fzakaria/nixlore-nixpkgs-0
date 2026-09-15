From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: move configure patching to tcl-8_6, make unconditional
Date: Tue, 15 Sep 2026 16:55:37 +0000
Message-ID: <563639.patch.e84650f82d68@nixpkgs.nixlore.dev>
In-Reply-To: <563639@nixpkgs.nixlore.dev>
References: <563639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563639/commits/e84650f82d68c355bb0f08031f9025a9e231e910
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.tcl-9_0`,
previously failing because unix/configure.in is specific to tcl 8.6.

making this unconditional ensures that type of error gets surfaced more
quickly in the future.
---
 pkgs/development/interpreters/tcl/8.6.nix     | 6 ++++++
 pkgs/development/interpreters/tcl/generic.nix | 4 ----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/8.6.nix b/pkgs/development/interpreters/tcl/8.6.nix
index 04162eb57023..66d71782ed72 100644
--- a/pkgs/development/interpreters/tcl/8.6.nix
+++ b/pkgs/development/interpreters/tcl/8.6.nix
@@ -2,6 +2,7 @@
   callPackage,
   fetchurl,
   fetchpatch,
+  stdenv,
   ...
 }@args:
 
@@ -44,5 +45,10 @@ callPackage ./generic.nix (
       # Backport of upstream check-in `fd06472ef41e1d73`; see the patch.
       ./8.6-windows-disable-tzdata.patch
     ];
+
+    extraPatch = ''
+      substituteInPlace unix/configure unix/configure.in \
+        --replace-fail '`uname -s`' '${stdenv.hostPlatform.uname.system}'
+    '';
   }
 )
diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index f5d3e863361d..6099bd14b079 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -40,10 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/usr/lib/zoneinfo" "" \
       --replace-fail "/usr/local/etc/zoneinfo" ""
   ''
-  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    substituteInPlace unix/configure unix/configure.in \
-      --replace-fail '`uname -s`' '${stdenv.hostPlatform.uname.system}'
-  ''
   # A shared Cygwin build tries to configure the windows build system
   # to separately build these DLLs so it can load them later. That's
   # not gonna work for us --- in Nixpkgs this would need to be a
