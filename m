From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-box: 7.3.2 -> 8.0.1
Date: Sat, 14 Nov 2026 09:30:46 +0000
Message-ID: <588044.patch.93b6caa226fc@nixpkgs.nixlore.dev>
In-Reply-To: <588044@nixpkgs.nixlore.dev>
References: <588044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588044/commits/93b6caa226fc4cfacbf9ab6e94de9f5b5473c078
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cdgriffith/Box/blob/8.0.1/CHANGES.rst
---
 .../python-modules/python-box/default.nix     | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
index 34bc19a85741..6ed3239e8518 100644
--- a/pkgs/development/python-modules/python-box/default.nix
+++ b/pkgs/development/python-modules/python-box/default.nix
@@ -10,18 +10,19 @@
   setuptools,
   toml,
   tomli-w,
+  toon-format,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-box";
-  version = "7.3.2";
+  version = "8.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdgriffith";
     repo = "Box";
-    tag = version;
-    hash = "sha256-aVPjIoizqC0OcG5ziy/lvp/JsFSUvcLUqJ03mKViKFs=";
+    tag = finalAttrs.version;
+    hash = "sha256-7/yr4nQHd2SqH8tNoOWbss0weDNPYk5b1XkqjdskDYQ=";
   };
 
   build-system = [
@@ -43,7 +44,11 @@ buildPythonPackage rec {
     msgpack = [ msgpack ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.all;
+  nativeCheckInputs = [
+    pytestCheckHook
+    toon-format
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   disabledTests = [
     # ruamel 8.18.13 update changed white space rules
@@ -55,8 +60,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python dictionaries with advanced dot notation access";
     homepage = "https://github.com/cdgriffith/Box";
-    changelog = "https://github.com/cdgriffith/Box/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/cdgriffith/Box/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
