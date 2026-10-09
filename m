From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_6_0: fix build with enableExperimental
Date: Fri, 09 Oct 2026 16:41:17 +0000
Message-ID: <572178.patch.fb7345820937@nixpkgs.nixlore.dev>
In-Reply-To: <572178@nixpkgs.nixlore.dev>
References: <572178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572178/commits/fb7345820937059ae86e000b284ba042020b6882
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2.54, ENABLE_EXPERIMENTAL_FEATURES turns on USE_VULKAN
(https://commits.webkit.org/312679@main), which requires zeux/volk.
---
 pkgs/by-name/we/webkitgtk_6_0/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index 71d9fa3be1d0..46c7856631a8 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -56,6 +56,8 @@
   freetype,
   openssl,
   openxr-loader,
+  vulkan-headers,
+  vulkan-volk,
   sqlite,
   gst_all_1,
   bubblewrap,
@@ -72,6 +74,7 @@
   withLibsecret ? true,
   systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemdLibs,
   testers,
+  webkitgtk_6_0,
   directoryListingUpdater,
   fetchpatch,
 }:
@@ -197,6 +200,10 @@ clangStdenv.mkDerivation (finalAttrs: {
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
@@ -254,7 +261,13 @@ clangStdenv.mkDerivation (finalAttrs: {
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
 
