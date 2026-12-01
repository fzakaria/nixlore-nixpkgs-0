From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] home-assistant-custom-lovelace-modules.horizon-card: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:15 +0000
Message-ID: <595864.patch.86f9f40b8b9c@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/86f9f40b8b9cfa59f6315f1a7fb7dd619c73eb5c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/horizon-card/package.nix  | 11 +++--------
 .../horizon-card/yarn-fix.patch                       |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
index 5cf5e506d029..34e1580e2caa 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   stdenvNoCC,
   yarn-berry,
-  substitute,
+  replaceVars,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -21,13 +21,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     postFetch = ''
       cd $out
       patch -p1 < ${
-        (substitute {
-          src = ./yarn-fix.patch;
-          substitutions = [
-            "--replace-fail"
-            "YARN_LOCKFILE_VERSION_PLACEHOLDER"
-            yarn-berry.lockfileVersion
-          ];
+        (replaceVars ./yarn-fix.patch {
+          YARN_LOCKFILE_VERSION_PLACEHOLDER = yarn-berry.lockfileVersion;
         })
       }
     '';
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-fix.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-fix.patch
index 7a11f6399640..1796c8b5680b 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-fix.patch
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-fix.patch
@@ -15,6 +15,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
