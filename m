From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] joplin-cli: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:00 +0000
Message-ID: <595864.patch.00ad8ad07190@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/00ad8ad07190b3b16bff4dcf67c7de0645574ab8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-cli/package.nix    | 11 +++--------
 pkgs/by-name/jo/joplin-cli/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
index b0d81537b620..00f4e449e452 100644
--- a/pkgs/by-name/jo/joplin-cli/package.nix
+++ b/pkgs/by-name/jo/joplin-cli/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   nodejs,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   yarn-berry_4,
   python3,
   pkg-config,
@@ -27,13 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
       rm $out/packages/app-cli/tests/support/photo*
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
diff --git a/pkgs/by-name/jo/joplin-cli/yarn-fix.patch b/pkgs/by-name/jo/joplin-cli/yarn-fix.patch
index a8f1e95226ee..40b58403c961 100644
--- a/pkgs/by-name/jo/joplin-cli/yarn-fix.patch
+++ b/pkgs/by-name/jo/joplin-cli/yarn-fix.patch
@@ -21,6 +21,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10
  
