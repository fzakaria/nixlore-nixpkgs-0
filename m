From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Sat, 24 Oct 2026 18:33:49 +0000
Message-ID: <578423.patch.5668333f536c@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/5668333f536c00bde7329d40403f36d4ecf8dc98
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wtforms/wtforms/compare/3.2.1...3.3.2

Changelog: https://github.com/wtforms/wtforms/blob/3.3.2/CHANGES.rst
---
 .../python-modules/wtforms/3_3.nix            | 58 -------------------
 .../python-modules/wtforms/default.nix        | 22 +++----
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 11 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wtforms/3_3.nix

diff --git a/pkgs/development/python-modules/wtforms/3_3.nix b/pkgs/development/python-modules/wtforms/3_3.nix
deleted file mode 100644
index b73bad7f1a9e..000000000000
--- a/pkgs/development/python-modules/wtforms/3_3.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  babel,
-  hatchling,
-  setuptools,
-
-  # dependencies
-  markupsafe,
-
-  # optional-dependencies
-  email-validator,
-
-  # tests
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "wtforms";
-  version = "3.3.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "wtforms";
-    repo = "wtforms";
-    tag = finalAttrs.version;
-    hash = "sha256-4UmvzAcEt+dsXLGfAHgG/uN4QEh9uQvMgrjWJn65wIE=";
-  };
-
-  build-system = [
-    babel
-    hatchling
-    setuptools
-  ];
-
-  dependencies = [ markupsafe ];
-
-  optional-dependencies = {
-    email = [ email-validator ];
-  };
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
-
-  pythonImportsCheck = [ "wtforms" ];
-
-  meta = {
-    description = "Flexible forms validation and rendering library for Python";
-    homepage = "https://github.com/wtforms/wtforms";
-    changelog = "https://github.com/wtforms/wtforms/blob/${finalAttrs.src.tag}/CHANGES.rst";
-    license = lib.licenses.bsd3;
-  };
-})
diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
index 5118bac76663..2640c7e1e8a7 100644
--- a/pkgs/development/python-modules/wtforms/default.nix
+++ b/pkgs/development/python-modules/wtforms/default.nix
@@ -18,25 +18,25 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wtforms";
-  version = "3.2.1";
+  version = "3.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pallets-eco";
+    owner = "wtforms";
     repo = "wtforms";
-    tag = version;
-    hash = "sha256-jwjP/wkk8MdNJbPE8MlkrH4DyR304Ju41nN4lMo3jFs=";
+    tag = finalAttrs.version;
+    hash = "sha256-vV9gWOq2WrJCltcpYvEYZl1vxyK+CyHJEAwiIY+stXk=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     babel
     hatchling
     setuptools
   ];
 
-  propagatedBuildInputs = [ markupsafe ];
+  dependencies = [ markupsafe ];
 
   optional-dependencies = {
     email = [ email-validator ];
@@ -45,14 +45,14 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "wtforms" ];
 
   meta = {
     description = "Flexible forms validation and rendering library for Python";
-    homepage = "https://github.com/pallets-eco/wtforms";
-    changelog = "https://github.com/pallets-eco/wtforms/blob/${version}/CHANGES.rst";
+    homepage = "https://github.com/wtforms/wtforms";
+    changelog = "https://github.com/wtforms/wtforms/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
   };
-}
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..5ed0d7cfab7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23233,8 +23233,6 @@ self: super: with self; {
 
   wtforms-sqlalchemy = callPackage ../development/python-modules/wtforms-sqlalchemy { };
 
-  wtforms_3_3 = callPackage ../development/python-modules/wtforms/3_3.nix { };
-
   wunsen = callPackage ../development/python-modules/wunsen { };
 
   wurlitzer = callPackage ../development/python-modules/wurlitzer { };
