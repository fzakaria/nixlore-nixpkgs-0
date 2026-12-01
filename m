From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] learn6502: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:02 +0000
Message-ID: <595864.patch.a8c1f595820d@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/a8c1f595820db5e997ae905fc84e681fa9d943a9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/learn6502/package.nix    | 11 +++--------
 pkgs/by-name/le/learn6502/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/le/learn6502/package.nix b/pkgs/by-name/le/learn6502/package.nix
index 4131bb10d0b5..3648c13c1a31 100644
--- a/pkgs/by-name/le/learn6502/package.nix
+++ b/pkgs/by-name/le/learn6502/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   yarn-berry_4,
   nodejs,
   meson,
@@ -38,13 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/le/learn6502/yarn-fix.patch b/pkgs/by-name/le/learn6502/yarn-fix.patch
index 5a39ecd3f512..846ad86fd586 100644
--- a/pkgs/by-name/le/learn6502/yarn-fix.patch
+++ b/pkgs/by-name/le/learn6502/yarn-fix.patch
@@ -18,6 +18,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
