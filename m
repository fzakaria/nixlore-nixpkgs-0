From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.aarch64-multiplatform.tcl-9_0: fix build
Date: Tue, 15 Sep 2026 21:36:26 +0000
Message-ID: <563717.patch.69e1efdf7a98@nixpkgs.nixlore.dev>
In-Reply-To: <563717@nixpkgs.nixlore.dev>
References: <563717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563717/commits/69e1efdf7a984d30a402b7b38ca95ee4c9281aa5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 9.x, there's no configure.in but there's configure.ac.
---
 pkgs/development/interpreters/tcl/8.6.nix     | 7 +++++++
 pkgs/development/interpreters/tcl/9.0.nix     | 7 +++++++
 pkgs/development/interpreters/tcl/generic.nix | 4 ----
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/8.6.nix b/pkgs/development/interpreters/tcl/8.6.nix
index 04162eb57023..acd2951503d1 100644
--- a/pkgs/development/interpreters/tcl/8.6.nix
+++ b/pkgs/development/interpreters/tcl/8.6.nix
@@ -2,6 +2,8 @@
   callPackage,
   fetchurl,
   fetchpatch,
+  lib,
+  stdenv,
   ...
 }@args:
 
@@ -44,5 +46,10 @@ callPackage ./generic.nix (
       # Backport of upstream check-in `fd06472ef41e1d73`; see the patch.
       ./8.6-windows-disable-tzdata.patch
     ];
+
+    extraPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+      substituteInPlace unix/configure unix/configure.in \
+        --replace-fail '`uname -s`' '${stdenv.hostPlatform.uname.system}'
+    '';
   }
 )
diff --git a/pkgs/development/interpreters/tcl/9.0.nix b/pkgs/development/interpreters/tcl/9.0.nix
index c9a9e6054bba..a2e6f510f402 100644
--- a/pkgs/development/interpreters/tcl/9.0.nix
+++ b/pkgs/development/interpreters/tcl/9.0.nix
@@ -2,6 +2,8 @@
   callPackage,
   fetchpatch,
   fetchzip,
+  lib,
+  stdenv,
   ...
 }@args:
 
@@ -34,5 +36,10 @@ callPackage ./generic.nix (
         hash = "sha256-jEyT8GI8ZXNzL9OTX1z58fX8qlcixGwNlhFqxMiMga8=";
       })
     ];
+
+    extraPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+      substituteInPlace unix/configure unix/configure.ac \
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
