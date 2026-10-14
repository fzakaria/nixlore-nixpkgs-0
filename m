From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/82] swiftPackages.swift-build: patch sigtool to sign test bundles
Date: Wed, 14 Oct 2026 12:58:00 +0000
Message-ID: <574002.patch.fb477e58640a@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/fb477e58640af88a3f7815e318fd5e8dcb4432bd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Add-cstdint-header-for-GCC-16.patch  | 38 +++++++++++++++++++
 .../swift/by-name/sw/swift-build/package.nix  | 23 ++++++++++-
 2 files changed, 60 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/0001-Add-cstdint-header-for-GCC-16.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/0001-Add-cstdint-header-for-GCC-16.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/0001-Add-cstdint-header-for-GCC-16.patch
new file mode 100644
index 000000000000..277641e098da
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/0001-Add-cstdint-header-for-GCC-16.patch
@@ -0,0 +1,38 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 14 Oct 2026 11:03:47 -0400
+Subject: [PATCH] Add <cstdint> header for GCC 16
+
+---
+ bundle.cpp | 2 ++
+ commands.h | 1 +
+ 2 files changed, 3 insertions(+)
+
+diff --git a/bundle.cpp b/bundle.cpp
+index 788b569..a800e60 100644
+--- a/bundle.cpp
++++ b/bundle.cpp
+@@ -3,6 +3,8 @@
+ #include <fstream>
+ #include <sstream>
+ #include <stdexcept>
++#include <vector>
++
+ #include <sys/stat.h>
+ #include <unistd.h>
+ 
+diff --git a/commands.h b/commands.h
+index eac90ae..089d298 100644
+--- a/commands.h
++++ b/commands.h
+@@ -1,6 +1,7 @@
+ #ifndef SIGTOOL_COMMANDS_H
+ #define SIGTOOL_COMMANDS_H
+ 
++#include <cstdint>
+ #include <string>
+ 
+ namespace SigTool {
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index bbfdbf2edf6b..185ebef7bc97 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -3,6 +3,7 @@
   bashNonInteractive,
   cmake,
   coreutils,
+  cctools,
   darwin,
   diffutils,
   fetchFromGitHub,
@@ -36,6 +37,25 @@ let
   swift' = swift.override {
     enableRepl = false;
   };
+
+  # FIXME: Drop once `darwin.sigtool` has a new release.
+  sigtool = darwin.sigtool.overrideAttrs (old: {
+    version = "0.2.2-unstable-2026-10-14";
+    src = fetchFromGitHub {
+      owner = "nix-community";
+      repo = "sigtool";
+      rev = "de5de43c5f8bd97bce4de4a8cfc1b3708074a2b2";
+      hash = "sha256-VWe+SPQqDPtrAIZf1k6w5Eg4+ofAxlhr/qYCDxvpfOA=";
+    };
+    patches = [ ./0001-Add-cstdint-header-for-GCC-16.patch ];
+    # FIXME: `codesign_allocate` should probably be split into its own package for portability purposes.
+    postPatch =
+      (old.postPatch or "")
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        substituteInPlace commands.cpp \
+          --replace-fail 'codesign_allocate = "codesign_allocate";' 'codesign_allocate = "${cctools}/bin/codesign_allocate";'
+      '';
+  });
 in
 
 # Swift Build is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
@@ -59,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Remove as many impure paths as possible.
     (replaceVars ./patches/0001-replace-impure-paths.patch {
-      inherit (darwin) graphics_cmds sigtool;
+      inherit (darwin) graphics_cmds;
       inherit (llvmPackages) llvm;
       inherit (xcbuild) xcrun;
       inherit bashNonInteractive;
@@ -69,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit gnused;
       inherit iconv;
       inherit re-derq;
+      inherit sigtool;
       inherit what;
       tapi = lib.getBin libtapi;
     })
