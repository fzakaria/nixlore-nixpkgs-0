From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] treewide: Use compound licenses
Date: Mon, 28 Sep 2026 23:14:03 +0000
Message-ID: <568049.patch.e14f9d8fad8f@nixpkgs.nixlore.dev>
In-Reply-To: <568049@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049/commits/e14f9d8fad8f661c797e251b91c3a4bb54e93bf7
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit rewrites a hand-selected set of packages to use the modern
SPDX license expression-based meta.license form.
---
 pkgs/by-name/db/dbus-broker/package.nix  |  2 +-
 pkgs/by-name/ra/radicle-node/package.nix | 10 ++++++----
 pkgs/by-name/sp/speedtest-rs/package.nix | 10 ++++++----
 pkgs/by-name/ss/sss_code/package.nix     | 10 ++++++----
 pkgs/by-name/su/sudo-rs/package.nix      | 10 ++++++----
 pkgs/by-name/wg/wgpu-native/package.nix  | 10 ++++++----
 pkgs/by-name/wg/wgpu-utils/package.nix   | 10 ++++++----
 pkgs/by-name/wl/wlink/package.nix        | 10 ++++++----
 pkgs/by-name/wu/wuffs/package.nix        | 10 ++++++----
 pkgs/by-name/ze/zet/package.nix          | 10 ++++++----
 pkgs/tools/networking/iroh/default.nix   | 10 ++++++----
 11 files changed, 61 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index 966afa25b6b4..dd59f9faa64e 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -46,7 +46,7 @@ let
       meta = meta // {
         description = "C-Util Project is a collection of utility libraries for the C11 language";
         homepage = "https://c-util.github.io/";
-        license = [
+        license = lib.licenses.OR [
           lib.licenses.asl20
           lib.licenses.lgpl21Plus
         ];
diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 6ca5b5d52001..c1cdf8c32143 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -169,10 +169,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://radicle.dev";
     changelog = "https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     platforms = lib.platforms.unix;
     teams = [ lib.teams.radicle ];
     mainProgram = "rad";
diff --git a/pkgs/by-name/sp/speedtest-rs/package.nix b/pkgs/by-name/sp/speedtest-rs/package.nix
index af1ba5ad937e..f711d3517bd6 100644
--- a/pkgs/by-name/sp/speedtest-rs/package.nix
+++ b/pkgs/by-name/sp/speedtest-rs/package.nix
@@ -42,10 +42,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command line internet speedtest tool written in rust";
     homepage = "https://github.com/nelsonjchen/speedtest-rs";
     changelog = "https://github.com/nelsonjchen/speedtest-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "speedtest-rs";
   };
diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
index 3da0e36b08b9..6583a6c2fc86 100644
--- a/pkgs/by-name/ss/sss_code/package.nix
+++ b/pkgs/by-name/ss/sss_code/package.nix
@@ -55,10 +55,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Libraries and tools for building screenshots in a high-performance image format";
     mainProgram = "sss_code";
     homepage = "https://github.com/SergioRibera/sss";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ krovuxdev ];
   };
 })
diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index fa44dde06acd..cb2df6acdda6 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -95,10 +95,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Memory safe implementation of sudo and su";
     homepage = "https://github.com/trifectatechfoundation/sudo-rs";
     changelog = "${finalAttrs.meta.homepage}/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       adamcstephens
       nicoo
diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
index 19d517c838aa..fcec043aab51 100644
--- a/pkgs/by-name/wg/wgpu-native/package.nix
+++ b/pkgs/by-name/wg/wgpu-native/package.nix
@@ -55,10 +55,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Native WebGPU implementation based on wgpu-core";
     homepage = "https://github.com/gfx-rs/wgpu-native";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ niklaskorz ];
   };
 })
diff --git a/pkgs/by-name/wg/wgpu-utils/package.nix b/pkgs/by-name/wg/wgpu-utils/package.nix
index e0e1cf5102a5..51373e3a5009 100644
--- a/pkgs/by-name/wg/wgpu-utils/package.nix
+++ b/pkgs/by-name/wg/wgpu-utils/package.nix
@@ -48,10 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Safe and portable GPU abstraction in Rust, implementing WebGPU API";
     homepage = "https://wgpu.rs/";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ erictapen ];
     mainProgram = "wgpu-info";
   };
diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
index 2174adafb86a..a5de08cdcb4e 100644
--- a/pkgs/by-name/wl/wlink/package.nix
+++ b/pkgs/by-name/wl/wlink/package.nix
@@ -43,10 +43,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "WCH-Link flash tool for WCH's RISC-V MCUs(CH32V, CH56X, CH57X, CH58X, CH59X, CH32L103, CH32X035, CH641, CH643)";
     homepage = "https://github.com/ch32-rs/wlink";
     changelog = "https://github.com/ch32-rs/wlink/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     platforms = with lib.platforms; linux ++ lib.platforms.darwin ++ windows;
     broken = stdenv.hostPlatform.isWindows;
     maintainers = with lib.maintainers; [ jwillikers ];
diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
index 1239b3425ca5..10e7d2a87e9a 100644
--- a/pkgs/by-name/wu/wuffs/package.nix
+++ b/pkgs/by-name/wu/wuffs/package.nix
@@ -75,10 +75,12 @@ buildGoModule (finalAttrs: {
     description = "memory-safe programming language and standard library for wrangling untrusted data";
     mainProgram = "wuffs";
     pkgConfigModules = [ "wuffs" ];
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ schembriaiden ];
   };
 })
diff --git a/pkgs/by-name/ze/zet/package.nix b/pkgs/by-name/ze/zet/package.nix
index 769eb380f5f9..9c5bee472b61 100644
--- a/pkgs/by-name/ze/zet/package.nix
+++ b/pkgs/by-name/ze/zet/package.nix
@@ -28,10 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "zet";
     homepage = "https://github.com/yarrow/zet";
     changelog = "https://github.com/yarrow/zet/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/tools/networking/iroh/default.nix b/pkgs/tools/networking/iroh/default.nix
index 1496f6eeef76..3a51b237e0cb 100644
--- a/pkgs/tools/networking/iroh/default.nix
+++ b/pkgs/tools/networking/iroh/default.nix
@@ -39,10 +39,12 @@ let
       meta = {
         description = "Efficient IPFS for the whole world right now";
         homepage = "https://iroh.computer";
-        license = with lib.licenses; [
-          asl20
-          mit
-        ];
+        license =
+          with lib.licenses;
+          OR [
+            asl20
+            mit
+          ];
         maintainers = with lib.maintainers; [
           andreashgk
         ];
