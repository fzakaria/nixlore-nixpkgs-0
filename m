From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] eigenwallet: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:56 +0000
Message-ID: <595864.patch.01571ff64739@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/01571ff64739fa27082f14ed7cc620931ba9c903
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenwallet/package.nix    | 11 +++--------
 pkgs/by-name/ei/eigenwallet/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index 788d85b8aca0..34f679cf4a91 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -7,7 +7,7 @@
   jq,
   nodejs,
   pkg-config,
-  substitute,
+  replaceVars,
   typeshare,
   wrapGAppsHook3,
   yarn-berry_4,
@@ -39,13 +39,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
diff --git a/pkgs/by-name/ei/eigenwallet/yarn-fix.patch b/pkgs/by-name/ei/eigenwallet/yarn-fix.patch
index 4e23316ec3c0..7c7447189939 100644
--- a/pkgs/by-name/ei/eigenwallet/yarn-fix.patch
+++ b/pkgs/by-name/ei/eigenwallet/yarn-fix.patch
@@ -18,7 +18,7 @@ diff --git a/src-gui/yarn.lock b/src-gui/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
  "@babel/code-frame@npm:^7.0.0, @babel/code-frame@npm:^7.27.1":
