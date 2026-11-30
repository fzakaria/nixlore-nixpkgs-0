From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] hedgedoc: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:58 +0000
Message-ID: <595864.patch.f7876a0365fe@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/f7876a0365feac7812fe5770fdf3ac6561e0e6f4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hedgedoc/package.nix    | 11 +++--------
 pkgs/by-name/he/hedgedoc/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/he/hedgedoc/package.nix b/pkgs/by-name/he/hedgedoc/package.nix
index 0a73c3c2f2c7..0ff6f297285a 100644
--- a/pkgs/by-name/he/hedgedoc/package.nix
+++ b/pkgs/by-name/he/hedgedoc/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   makeBinaryWrapper,
   nodejs,
   python3,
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
diff --git a/pkgs/by-name/he/hedgedoc/yarn-fix.patch b/pkgs/by-name/he/hedgedoc/yarn-fix.patch
index c3f584b8e6dd..406a32b7365c 100644
--- a/pkgs/by-name/he/hedgedoc/yarn-fix.patch
+++ b/pkgs/by-name/he/hedgedoc/yarn-fix.patch
@@ -18,6 +18,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10
  
