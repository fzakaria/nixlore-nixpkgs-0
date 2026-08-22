From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_36: init at 36.0
Date: Sat, 22 Aug 2026 14:52:08 +0000
Message-ID: <555417.patch.6a1df0a9a09a@nixpkgs.nixlore.dev>
In-Reply-To: <555417@nixpkgs.nixlore.dev>
References: <555417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555417/commits/6a1df0a9a09a810e1f057d5049f5b20099c7d0ad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v36.0

Diff: https://github.com/protocolbuffers/protobuf/compare/v35.1...v36.0
---
 pkgs/development/libraries/protobuf/36.nix      | 9 +++++++++
 pkgs/development/libraries/protobuf/generic.nix | 7 ++++---
 pkgs/top-level/all-packages.nix                 | 2 ++
 3 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/protobuf/36.nix

diff --git a/pkgs/development/libraries/protobuf/36.nix b/pkgs/development/libraries/protobuf/36.nix
new file mode 100644
index 000000000000..aa7491b463dd
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/36.nix
@@ -0,0 +1,9 @@
+{ callPackage, ... }@args:
+
+callPackage ./generic.nix (
+  {
+    version = "36.0";
+    hash = "sha256-VGXFfqLm7IEJ9MQpMYhdVW5qPZbrYZ6q+0Y1TqQkjks=";
+  }
+  // args
+)
diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 9b9301fef135..45db4049d10a 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -79,13 +79,14 @@ stdenv.mkDerivation (finalAttrs: {
       # https://github.com/protocolbuffers/protobuf/pull/25683
       ./fix-upb-packed-enum-be.patch
     ]
-    ++ lib.optionals (lib.versionAtLeast version "34") [
+    ++ lib.optionals ((lib.versionAtLeast version "34") && (lib.versionOlder version "36")) [
       # upb linker-array fix for newer toolchains (notably GCC 15):
       # `UPB_linkarr_internal_empty_upb_AllExts` can conflict with extension
       # entries in `linkarr_upb_AllExts` during test builds.
       # Context: https://github.com/protocolbuffers/protobuf/issues/21021
       ./fix-upb-linkarr-sentinel-init.patch
-
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "34") [
       # Fix BoolKeys test on big-endian
       # https://github.com/protocolbuffers/protobuf/pull/25862
       ./fix-BoolKeys-test-on-be.patch
@@ -106,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     # Keep the sentinel macro non-retained for GCC 15+ to match generated
     # extension objects in linker arrays and avoid section type conflicts.
-    + lib.optionalString (lib.versionAtLeast version "34") ''
+    + lib.optionalString ((lib.versionAtLeast version "34") && (lib.versionOlder version "36")) ''
       substituteInPlace upb/port/def.inc \
         --replace-fail \
           '#define UPB_LINKARR_SENTINEL UPB_RETAIN __attribute__((weak, used))' \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96c12dfee589..929416a21e10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6430,6 +6430,7 @@ with pkgs;
 
   inherit
     ({
+      protobuf_36 = callPackage ../development/libraries/protobuf/36.nix { };
       protobuf_35 = callPackage ../development/libraries/protobuf/35.nix { };
       protobuf_34 = callPackage ../development/libraries/protobuf/34.nix { };
       protobuf_33 = callPackage ../development/libraries/protobuf/33.nix { };
@@ -6449,6 +6450,7 @@ with pkgs;
         abseil-cpp = abseil-cpp_202103;
       };
     })
+    protobuf_36
     protobuf_35
     protobuf_34
     protobuf_33
