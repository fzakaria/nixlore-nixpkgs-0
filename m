From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.sqliteschema: relax typepy
Date: Sun, 17 May 2026 06:11:04 +0000
Message-ID: <521166.patch.09a82538fa9d@nixpkgs.nixlore.dev>
In-Reply-To: <521166@nixpkgs.nixlore.dev>
References: <521166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521166/commits/09a82538fa9d5027e17655ca5d479bdfa9b1ee6d
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqliteschema/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sqliteschema/default.nix b/pkgs/development/python-modules/sqliteschema/default.nix
index aa985a8fe238..7183bcb24f5e 100644
--- a/pkgs/development/python-modules/sqliteschema/default.nix
+++ b/pkgs/development/python-modules/sqliteschema/default.nix
@@ -10,6 +10,7 @@
   tabledata,
   typepy,
   pytestCheckHook,
+  pythonRelaxDepsHook,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools
     setuptools-scm
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -43,6 +45,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sqliteschema" ];
 
+  pythonRelaxDeps = [
+    "typepy"
+  ];
+
   # Enabling tests would trigger infinite recursion due to circular
   # dependency between this package and simplesqlite.
   # Therefore, we enable tests only when building passthru.tests.
