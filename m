From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] insulator2: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:59 +0000
Message-ID: <595864.patch.0056c16952b2@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/0056c16952b2788c9097993645bf9f682f260ab3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insulator2/package.nix    | 11 +++--------
 pkgs/by-name/in/insulator2/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 93275d2bb39a..7e91caa52c9b 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -3,7 +3,7 @@
   stdenv,
 
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   yarn-berry_4,
 
   cargo,
@@ -39,13 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/in/insulator2/yarn-fix.patch b/pkgs/by-name/in/insulator2/yarn-fix.patch
index 868db25c8d32..2eea257c0db5 100644
--- a/pkgs/by-name/in/insulator2/yarn-fix.patch
+++ b/pkgs/by-name/in/insulator2/yarn-fix.patch
@@ -16,6 +16,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
