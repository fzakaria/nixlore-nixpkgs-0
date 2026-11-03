From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_6_0: fix build with enableExperimental
Date: Tue, 03 Nov 2026 21:26:17 +0000
Message-ID: <582834.patch.399de232e0f3@nixpkgs.nixlore.dev>
In-Reply-To: <582834@nixpkgs.nixlore.dev>
References: <582834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582834/commits/399de232e0f37c8318e31ea87ab06021a5e47ce6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2.54, ENABLE_EXPERIMENTAL_FEATURES turns on USE_VULKAN
(https://commits.webkit.org/312679@main), which requires zeux/volk.

(cherry picked from commit fb7345820937059ae86e000b284ba042020b6882)
---
 pkgs/development/libraries/webkitgtk/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index d24d51cc2277..feaaf66568fd 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -57,6 +57,8 @@
   freetype,
   openssl,
   openxr-loader,
+  vulkan-headers,
+  vulkan-volk,
   sqlite,
   gst-plugins-base,
   gst-plugins-bad,
@@ -74,6 +76,7 @@
   withLibsecret ? true,
   systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemdLibs,
   testers,
+  webkitgtk_6_0,
   directoryListingUpdater,
   fetchpatch,
 }:
@@ -200,6 +203,10 @@ clangStdenv.mkDerivation (finalAttrs: {
     librice
     # For ENABLE_WEBXR
     openxr-loader
+    # For USE_VULKAN
+    vulkan-volk
+    # https://bugs.webkit.org/show_bug.cgi?id=327027
+    vulkan-headers
   ]
   ++ lib.optionals withLibsecret [
     libsecret
@@ -257,7 +264,13 @@ clangStdenv.mkDerivation (finalAttrs: {
   requiredSystemFeatures = [ "big-parallel" ];
 
   passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests = {
+      experimental = webkitgtk_6_0.override {
+        enableExperimental = true;
+        inherit gtk4;
+      };
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
     updateScript = directoryListingUpdater { };
   };
 
