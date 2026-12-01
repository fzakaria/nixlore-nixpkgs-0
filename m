From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] koito: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:01 +0000
Message-ID: <595864.patch.e2d29993269a@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/e2d29993269a0949c66af69cdd1e6b069b2b9105
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koito/package.nix    | 11 +++--------
 pkgs/by-name/ko/koito/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ko/koito/package.nix b/pkgs/by-name/ko/koito/package.nix
index fd1dc293ed3f..ac0f34192312 100644
--- a/pkgs/by-name/ko/koito/package.nix
+++ b/pkgs/by-name/ko/koito/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   yarn-berry_4,
   callPackage,
   pkg-config,
@@ -24,13 +24,8 @@ buildGoModule (finalAttrs: {
     postFetch = ''
       cd $out/client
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
diff --git a/pkgs/by-name/ko/koito/yarn-fix.patch b/pkgs/by-name/ko/koito/yarn-fix.patch
index 7b3deff55c1d..ade43daa1be7 100644
--- a/pkgs/by-name/ko/koito/yarn-fix.patch
+++ b/pkgs/by-name/ko/koito/yarn-fix.patch
@@ -6,6 +6,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 9
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
