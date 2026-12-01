From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] python3Packages.locust: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:03 +0000
Message-ID: <595864.patch.8ae9a166b66b@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/8ae9a166b66b630b95734c5ce63d082cf8d9ee72
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/locust/default.nix    | 11 +++--------
 pkgs/development/python-modules/locust/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
index 9007951e06a3..e99e6eab59c3 100644
--- a/pkgs/development/python-modules/locust/default.nix
+++ b/pkgs/development/python-modules/locust/default.nix
@@ -4,7 +4,7 @@
   python,
   callPackage,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   hatchling,
   hatch-vcs,
   pytestCheckHook,
@@ -44,13 +44,8 @@ buildPythonPackage rec {
     postFetch = ''
       cd $out/locust/webui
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
diff --git a/pkgs/development/python-modules/locust/yarn-fix.patch b/pkgs/development/python-modules/locust/yarn-fix.patch
index 69c087950139..9a72cd693501 100644
--- a/pkgs/development/python-modules/locust/yarn-fix.patch
+++ b/pkgs/development/python-modules/locust/yarn-fix.patch
@@ -17,6 +17,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
