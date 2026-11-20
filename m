From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_androidndkPkgs:_androidndkPkgs=5F27_=E2=86=92_andro?= =?utf-8?q?idndkPkgs=5F30?=
Date: Fri, 20 Nov 2026 14:23:12 +0000
Message-ID: <590878.patch.bfb701025d37@nixpkgs.nixlore.dev>
In-Reply-To: <590878@nixpkgs.nixlore.dev>
References: <590878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590878/commits/bfb701025d37d3c295e770b64b4e4699dce1c2ae
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://groups.google.com/g/android-ndk-announce/c/P3UWFg0jdpE
changelog: https://github.com/android/ndk/wiki/Changelog-r30
---
 doc/release-notes/rl-2705.section.md |  7 ++++---
 lib/systems/examples.nix             | 12 ++++++------
 pkgs/top-level/all-packages.nix      |  2 +-
 3 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f4d297a3d27f..f1c47776f5a8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -1,6 +1,7 @@
 # Nixpkgs 27.05 ("Axolotl", 2027.05/??) {#sec-nixpkgs-release-27.05}
 
 ## Highlights {#sec-nixpkgs-release-27.05-highlights}
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - Create the first release note entry in this section!
@@ -39,6 +40,9 @@
 
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
+- The default Android NDK version has been raised to 30, and the default SDK version to 37.
+  NDK 27 has been removed, as it is end‐of‐life.
+
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
@@ -62,13 +66,10 @@
 
 - `lib.getExe drv` no longer falls back to `drv.pname` when `drv.meta.mainProgram` is unset, `mainProgram` is now required.
 
-
 ### Deprecations {#sec-nixpkgs-release-27.05-lib-deprecations}
 
 - Create the first release note entry in this section!
 
-
 ### Additions and Improvements {#sec-nixpkgs-release-27.05-lib-additions-improvements}
 
 - Create the first release note entry in this section!
-
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 1e6b56c90211..c8a004489d3b 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -75,8 +75,8 @@ rec {
   armv7a-android-prebuilt = {
     config = "armv7a-unknown-linux-androideabi";
     rust.rustcTarget = "armv7-linux-androideabi";
-    androidSdkVersion = "35";
-    androidNdkVersion = "27";
+    androidSdkVersion = "37";
+    androidNdkVersion = "30";
     useAndroidPrebuilt = true;
   }
   // platforms.armv7a-android;
@@ -84,15 +84,15 @@ rec {
   aarch64-android-prebuilt = {
     config = "aarch64-unknown-linux-android";
     rust.rustcTarget = "aarch64-linux-android";
-    androidSdkVersion = "35";
-    androidNdkVersion = "27";
+    androidSdkVersion = "37";
+    androidNdkVersion = "30";
     useAndroidPrebuilt = true;
   };
 
   aarch64-android = {
     config = "aarch64-unknown-linux-android";
-    androidSdkVersion = "35";
-    androidNdkVersion = "27";
+    androidSdkVersion = "37";
+    androidNdkVersion = "30";
     useAndroidPrebuilt = false;
     useLLVM = true;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9d5d9638678..d0fe6d183306 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1346,7 +1346,7 @@ with pkgs;
 
   androidenv = callPackage ../development/mobile/androidenv { };
 
-  androidndkPkgs = androidndkPkgs_27;
+  androidndkPkgs = androidndkPkgs_30;
   androidndkPkgs_27 = (callPackage ../development/androidndk-pkgs { })."27";
   androidndkPkgs_28 = (callPackage ../development/androidndk-pkgs { })."28";
   androidndkPkgs_29 = (callPackage ../development/androidndk-pkgs { })."29";
