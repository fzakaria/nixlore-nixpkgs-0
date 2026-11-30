From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] eas-cli: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:55 +0000
Message-ID: <595864.patch.e51ff48c57c4@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/e51ff48c57c460aa8539a8d05f613a5bfb5aac00
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eas-cli/package.nix    | 11 +++--------
 pkgs/by-name/ea/eas-cli/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index 7c23ee996afd..2a5d046395c2 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   yarn-berry_4,
   nodejs,
   jq,
@@ -23,13 +23,8 @@ let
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
diff --git a/pkgs/by-name/ea/eas-cli/yarn-fix.patch b/pkgs/by-name/ea/eas-cli/yarn-fix.patch
index a67bb75f0925..c06904910532 100644
--- a/pkgs/by-name/ea/eas-cli/yarn-fix.patch
+++ b/pkgs/by-name/ea/eas-cli/yarn-fix.patch
@@ -15,6 +15,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
