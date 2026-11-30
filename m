From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] bloodhound-ce: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:53 +0000
Message-ID: <595864.patch.afd772662ece@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/afd772662eced380aa010b9244bf09ec75155935
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodhound-ce/package.nix    | 11 +++--------
 pkgs/by-name/bl/bloodhound-ce/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
index 2c314faf2013..48d767842a5e 100644
--- a/pkgs/by-name/bl/bloodhound-ce/package.nix
+++ b/pkgs/by-name/bl/bloodhound-ce/package.nix
@@ -8,7 +8,7 @@
   p7zip,
   python3,
   stdenv,
-  substitute,
+  replaceVars,
   versionCheckHook,
   yarn-berry_4,
 }:
@@ -35,13 +35,8 @@ let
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
diff --git a/pkgs/by-name/bl/bloodhound-ce/yarn-fix.patch b/pkgs/by-name/bl/bloodhound-ce/yarn-fix.patch
index cfcd4d2121d6..432f3e8cfcbd 100644
--- a/pkgs/by-name/bl/bloodhound-ce/yarn-fix.patch
+++ b/pkgs/by-name/bl/bloodhound-ce/yarn-fix.patch
@@ -6,6 +6,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10
  
