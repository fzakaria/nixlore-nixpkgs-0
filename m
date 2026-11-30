From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] electron-fiddle: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:57 +0000
Message-ID: <595864.patch.41d052366579@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/41d052366579bfdc4514ab09bc3471458048a239
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-fiddle/package.nix    | 11 +++--------
 pkgs/by-name/el/electron-fiddle/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index cfe7cf999881..6718b4743fb3 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -9,7 +9,7 @@
   stdenvNoCC,
   util-linux,
   yarn-berry_4,
-  substitute,
+  replaceVars,
   zip,
 }:
 
@@ -29,13 +29,8 @@ let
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
diff --git a/pkgs/by-name/el/electron-fiddle/yarn-fix.patch b/pkgs/by-name/el/electron-fiddle/yarn-fix.patch
index cf10d3150a43..7b1a28dca774 100644
--- a/pkgs/by-name/el/electron-fiddle/yarn-fix.patch
+++ b/pkgs/by-name/el/electron-fiddle/yarn-fix.patch
@@ -18,7 +18,7 @@ index 365f8b4d..ffa89a3d 100644
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
 diff --git a/yarn.lock b/yarn.lock
