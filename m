From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] uppy-companion: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:11 +0000
Message-ID: <595864.patch.c4309aae6f59@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/c4309aae6f59f863b92ea6022e80d935b9092594
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uppy-companion/package.nix    | 11 +++--------
 pkgs/by-name/up/uppy-companion/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/up/uppy-companion/package.nix b/pkgs/by-name/up/uppy-companion/package.nix
index c9935fbebb75..8cd6a22370cd 100644
--- a/pkgs/by-name/up/uppy-companion/package.nix
+++ b/pkgs/by-name/up/uppy-companion/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   nodejs,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   yarn-berry_4,
 }:
 
@@ -22,13 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/up/uppy-companion/yarn-fix.patch b/pkgs/by-name/up/uppy-companion/yarn-fix.patch
index 10fddf10793a..c84627df6f42 100644
--- a/pkgs/by-name/up/uppy-companion/yarn-fix.patch
+++ b/pkgs/by-name/up/uppy-companion/yarn-fix.patch
@@ -17,6 +17,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10
  
