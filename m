From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] linkwarden: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:05 +0000
Message-ID: <595864.patch.18ae991560bb@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/18ae991560bba01a45186e386993863841a8c3f8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkwarden/package.nix    | 11 +++--------
 pkgs/by-name/li/linkwarden/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index b1041ab8a87c..c1f100524e07 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -4,7 +4,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   yarn-berry,
-  substitute,
+  replaceVars,
   makeBinaryWrapper,
   nixosTests,
   stdenv,
@@ -83,13 +83,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/li/linkwarden/yarn-fix.patch b/pkgs/by-name/li/linkwarden/yarn-fix.patch
index 7a11f6399640..1796c8b5680b 100644
--- a/pkgs/by-name/li/linkwarden/yarn-fix.patch
+++ b/pkgs/by-name/li/linkwarden/yarn-fix.patch
@@ -15,6 +15,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
