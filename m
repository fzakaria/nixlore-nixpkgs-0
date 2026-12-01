From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] ytmdesktop: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:13 +0000
Message-ID: <595864.patch.1f4b3f83c413@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/1f4b3f83c413e33678c0ae9e808fe6cdc15cd5f9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytmdesktop/package.nix    | 11 +++--------
 pkgs/by-name/yt/ytmdesktop/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index f6cd1f87a431..256053eab67e 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -9,7 +9,7 @@
   makeWrapper,
   nodejs,
   yarn-berry_4,
-  substitute,
+  replaceVars,
   zip,
 
   electron,
@@ -39,13 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
       # Remove after upstream updates to Yarn 4.14
       # https://github.com/ytmdesktop/ytmdesktop/blob/v2.0.11/package.json#L77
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
diff --git a/pkgs/by-name/yt/ytmdesktop/yarn-fix.patch b/pkgs/by-name/yt/ytmdesktop/yarn-fix.patch
index b7de21d69201..40adfa45bca6 100644
--- a/pkgs/by-name/yt/ytmdesktop/yarn-fix.patch
+++ b/pkgs/by-name/yt/ytmdesktop/yarn-fix.patch
@@ -17,6 +17,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
