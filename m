From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] tilt: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:10 +0000
Message-ID: <595864.patch.8f9ddd36c565@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/8f9ddd36c5652b7b381613721c3b4aab2fb22858
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilt/package.nix    | 11 +++--------
 pkgs/by-name/ti/tilt/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ti/tilt/package.nix b/pkgs/by-name/ti/tilt/package.nix
index e818f441f938..bed81db7df0b 100644
--- a/pkgs/by-name/ti/tilt/package.nix
+++ b/pkgs/by-name/ti/tilt/package.nix
@@ -1,6 +1,6 @@
 {
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   callPackage,
   yarn-berry,
 }:
@@ -24,13 +24,8 @@ let
       postFetch = ''
         cd $out/web
         patch -p1 < ${
-          (substitute {
-            src = ./yarn-fix.patch;
-            substitutions = [
-              "--replace-fail"
-              "YARN_LOCKFILE_VERSION_PLACEHOLDER"
-              yarn-berry.lockfileVersion
-            ];
+          (replaceVars ./yarn-fix.patch {
+            YARN_LOCKFILE_VERSION_PLACEHOLDER = yarn-berry.lockfileVersion;
           })
         }
       '';
diff --git a/pkgs/by-name/ti/tilt/yarn-fix.patch b/pkgs/by-name/ti/tilt/yarn-fix.patch
index 925ce855de11..257b1812472b 100644
--- a/pkgs/by-name/ti/tilt/yarn-fix.patch
+++ b/pkgs/by-name/ti/tilt/yarn-fix.patch
@@ -18,7 +18,7 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10
  
 diff --git a/yarn.lock b/yarn.lock
