From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] treewide: disable python bulk updater for monorepo pypa/setuptools
Date: Fri, 18 Sep 2026 19:12:16 +0000
Message-ID: <564691.patch.1c587124b383@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/1c587124b383faba281f9f3421fe00e355bfd719
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/80.nix      | 8 ++++++--
 pkgs/development/python-modules/setuptools/default.nix | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/80.nix b/pkgs/development/python-modules/setuptools/80.nix
index db2a7edf0756..a69d1704d1d1 100644
--- a/pkgs/development/python-modules/setuptools/80.nix
+++ b/pkgs/development/python-modules/setuptools/80.nix
@@ -39,8 +39,12 @@ buildPythonPackage (finalAttrs: {
   # Requires pytest, causing infinite recursion.
   doCheck = false;
 
-  passthru.tests = {
-    inherit distutils_80;
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    tests = {
+      inherit distutils_80;
+    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 208a7b8f8253..dd8625117916 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -39,8 +39,12 @@ buildPythonPackage (finalAttrs: {
   # Requires pytest, causing infinite recursion.
   doCheck = false;
 
-  passthru.tests = {
-    inherit distutils;
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    tests = {
+      inherit distutils;
+    };
   };
 
   meta = {
