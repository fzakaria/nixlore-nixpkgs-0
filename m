From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aspy-refactor-imports: deduplicate package
Date: Fri, 22 May 2026 08:43:40 +0000
Message-ID: <522958.patch.997991e0db77@nixpkgs.nixlore.dev>
In-Reply-To: <522958@nixpkgs.nixlore.dev>
References: <522958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522958/commits/997991e0db772f40c481b991fa197ae79d064ad8
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream has been renamed to classify-imports, which is packaged seperately in nixpkgs.

alias the package for now, drop with next release
---
 .../aspy-refactor-imports/default.nix         | 34 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aspy-refactor-imports/default.nix

diff --git a/pkgs/development/python-modules/aspy-refactor-imports/default.nix b/pkgs/development/python-modules/aspy-refactor-imports/default.nix
deleted file mode 100644
index 01c580bb56b2..000000000000
--- a/pkgs/development/python-modules/aspy-refactor-imports/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  stdenv,
-}:
-
-buildPythonPackage rec {
-  pname = "aspy-refactor-imports";
-  version = "4.2.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "asottile";
-    repo = "aspy.refactor_imports";
-    tag = "v${version}";
-    sha256 = "sha256-f5wZfisKz9WGdq6u0rd/zg2CfMwWvQeR8xZQNbD7KfU=";
-  };
-
-  pythonImportsCheck = [ "aspy.refactor_imports" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # fails on darwin due to case-insensitive file system
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [ "test_application_directory_case" ];
-
-  meta = {
-    description = "Utilities for refactoring imports in python-like syntax";
-    homepage = "https://github.com/asottile/aspy.refactor_imports";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gador ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ea6e0ad256..333b29994810 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1080,7 +1080,7 @@ self: super: with self; {
 
   aspell-python = callPackage ../development/python-modules/aspell-python { };
 
-  aspy-refactor-imports = callPackage ../development/python-modules/aspy-refactor-imports { };
+  aspy-refactor-imports = callPackage ../development/python-modules/classify-imports { };
 
   aspy-yaml = callPackage ../development/python-modules/aspy-yaml { };
 
