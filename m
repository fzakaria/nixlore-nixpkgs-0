From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromium: gate Widevine handling on a widevineSupport flag
Date: Sun, 14 Jun 2026 16:12:40 +0000
Message-ID: <531708.patch.6417221b4ffc@nixpkgs.nixlore.dev>
In-Reply-To: <531708@nixpkgs.nixlore.dev>
References: <531708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531708/commits/6417221b4ffcd0685dd8cd48208579757598ae93
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/chromium/common.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 3d4138570f74..ae047a763b2b 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -229,6 +229,7 @@ let
   };
 
   isElectron = packageName == "electron";
+  widevineSupport = extraAttrs.widevineSupport or (packageName == "chromium");
   rustcVersion = buildPackages.rustc.version;
   llvmVersion = buildPackages.rustc.llvmPackages.llvm.version;
   # libpng has been replaced by the png rust crate
@@ -462,9 +463,8 @@ let
       # Optional patch to use SOURCE_DATE_EPOCH in compute_build_timestamp.py (should be upstreamed):
       ./patches/no-build-timestamps.patch
     ]
-    ++ lib.optionals (packageName == "chromium") [
-      # This patch is limited to chromium and ungoogled-chromium because electron-source sets
-      # enable_widevine to false.
+    ++ lib.optionals widevineSupport [
+      # Not applied to electron-source, which sets enable_widevine to false.
       #
       # The patch disables the automatic Widevine download (component) that happens at runtime
       # completely (~/.config/chromium/WidevineCdm/). This would happen if chromium encounters DRM
@@ -894,7 +894,7 @@ let
         use_gio = true;
         use_cups = cupsSupport;
       }
-      // lib.optionalAttrs (packageName == "chromium") {
+      // lib.optionalAttrs widevineSupport {
         # Enabling the Widevine here doesn't affect whether we can redistribute the chromium package.
         # Widevine in this drv is a bit more complex than just that. See Widevine patch somewhere above.
         enable_widevine = true;
@@ -1066,6 +1066,7 @@ stdenv.mkDerivation (
     "name"
     "gnFlags"
     "buildTargets"
+    "widevineSupport"
   ]
   // {
     passthru = base.passthru // (extraAttrs.passthru or { });
