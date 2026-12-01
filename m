From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] peacock: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:06 +0000
Message-ID: <595864.patch.c497632b7c73@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/c497632b7c73c926a2dd16f79a792bd3f0e0b9ad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peacock/package.nix    | 11 +++--------
 pkgs/by-name/pe/peacock/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pe/peacock/package.nix b/pkgs/by-name/pe/peacock/package.nix
index 855dfc417896..6b43cc17187e 100644
--- a/pkgs/by-name/pe/peacock/package.nix
+++ b/pkgs/by-name/pe/peacock/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   stdenv,
   nodejs,
   yarn-berry_4,
@@ -27,13 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/pe/peacock/yarn-fix.patch b/pkgs/by-name/pe/peacock/yarn-fix.patch
index 2d02497c0102..41e3ee963810 100644
--- a/pkgs/by-name/pe/peacock/yarn-fix.patch
+++ b/pkgs/by-name/pe/peacock/yarn-fix.patch
@@ -6,7 +6,7 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10
  
  "@aashutoshrathi/word-wrap@npm:^1.2.3":
