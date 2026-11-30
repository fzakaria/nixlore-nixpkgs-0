From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] affine: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:51 +0000
Message-ID: <595864.patch.3e51dd1a8a73@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/3e51dd1a8a7351c2f716aa90020d64858ab0bebd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affine/package.nix    | 11 +++--------
 pkgs/by-name/af/affine/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index dcdb19173fd6..e7b15aa8dc87 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   stdenvNoCC,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   rustPlatform,
   electron,
   nodejs_22,
@@ -59,13 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/af/affine/yarn-fix.patch b/pkgs/by-name/af/affine/yarn-fix.patch
index 00d7fda513dd..677686f66618 100644
--- a/pkgs/by-name/af/affine/yarn-fix.patch
+++ b/pkgs/by-name/af/affine/yarn-fix.patch
@@ -18,7 +18,7 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10
  
 diff --git a/yarn.lock b/yarn.lock
