From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: gate Widevine handling on a widevineSupport flag
Date: Sun, 26 Jul 2026 18:28:02 +0000
Message-ID: <546023.patch.7c12213eb497@nixpkgs.nixlore.dev>
In-Reply-To: <546023@nixpkgs.nixlore.dev>
References: <546023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546023/commits/7c12213eb497b2f06a1c7859881cdfab013be1a7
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
