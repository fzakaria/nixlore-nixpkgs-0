From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] synapse-admin: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:09 +0000
Message-ID: <595864.patch.725c6e26a85e@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/725c6e26a85e02364b7728fd8c4f8ec2fc3c8537
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synapse-admin/package.nix    | 11 +++--------
 pkgs/by-name/sy/synapse-admin/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sy/synapse-admin/package.nix b/pkgs/by-name/sy/synapse-admin/package.nix
index bc35a9673281..5d029e659920 100644
--- a/pkgs/by-name/sy/synapse-admin/package.nix
+++ b/pkgs/by-name/sy/synapse-admin/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   nodejs,
   yarn-berry,
   cacert,
@@ -32,13 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/sy/synapse-admin/yarn-fix.patch b/pkgs/by-name/sy/synapse-admin/yarn-fix.patch
index b18faa94fbb0..27da0133a4e2 100644
--- a/pkgs/by-name/sy/synapse-admin/yarn-fix.patch
+++ b/pkgs/by-name/sy/synapse-admin/yarn-fix.patch
@@ -15,7 +15,7 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
 diff --git a/yarn.lock b/yarn.lock
