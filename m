From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] vultisig-cli: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:12 +0000
Message-ID: <595864.patch.7cb86e758fcb@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/7cb86e758fcba53c615a535a48d177ba66e53580
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vultisig-cli/package.nix    | 11 +++--------
 pkgs/by-name/vu/vultisig-cli/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vu/vultisig-cli/package.nix b/pkgs/by-name/vu/vultisig-cli/package.nix
index 8de1998919d2..bf6eaefef101 100644
--- a/pkgs/by-name/vu/vultisig-cli/package.nix
+++ b/pkgs/by-name/vu/vultisig-cli/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nodejs,
   yarn-berry,
-  substitute,
+  replaceVars,
   makeWrapper,
 }:
 
@@ -23,13 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/vu/vultisig-cli/yarn-fix.patch b/pkgs/by-name/vu/vultisig-cli/yarn-fix.patch
index 99385ae64a32..bdfaac57133e 100644
--- a/pkgs/by-name/vu/vultisig-cli/yarn-fix.patch
+++ b/pkgs/by-name/vu/vultisig-cli/yarn-fix.patch
@@ -17,6 +17,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
