From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] home-assistant-custom-lovelace-modules.advanced-camera-card: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:14 +0000
Message-ID: <595864.patch.fa0624decebb@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/fa0624decebbb081b4928e010d1e1ba35ade5030
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../advanced-camera-card/package.nix                  | 11 +++--------
 .../advanced-camera-card/yarn-fix.patch               |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
index 03703faf41a9..631f04ec5b15 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   dart-sass,
   yarn-berry_4,
   nodejs,
@@ -24,13 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     postFetch = ''
       cd $out
       patch -p1 < ${
-        (substitute {
-          src = ./yarn-fix.patch;
-          substitutions = [
-            "--replace-fail"
-            "YARN_LOCKFILE_VERSION_PLACEHOLDER"
-            yarn-berry_4.lockfileVersion
-          ];
+        (replaceVars ./yarn-fix.patch {
+          YARN_LOCKFILE_VERSION_PLACEHOLDER = yarn-berry_4.lockfileVersion;
         })
       }
     '';
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/yarn-fix.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/yarn-fix.patch
index 868db25c8d32..2eea257c0db5 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/yarn-fix.patch
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/yarn-fix.patch
@@ -16,6 +16,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
