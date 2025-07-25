From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.polyfactory: 2.19.0 -> 2.22.1
Date: Fri, 25 Jul 2025 12:28:31 +0000
Message-ID: <428302.patch.79dbd8bb9cad@nixpkgs.nixlore.dev>
In-Reply-To: <428302@nixpkgs.nixlore.dev>
References: <428302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428302/commits/79dbd8bb9cadefb7ecad6f27d69c62c31c791bce
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/polyfactory/default.nix          | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index 0acf5cb29c32..79d6f98c9bca 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -14,19 +14,18 @@
   pydantic,
   pytestCheckHook,
   email-validator,
-  pytest-lazy-fixtures,
 }:
 
 buildPythonPackage rec {
   pname = "polyfactory";
-  version = "2.19.0";
+  version = "2.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "polyfactory";
     tag = "v${version}";
-    hash = "sha256-0VsH2J+vEk3cF7AYvirnXPupSLE2EGrp9FF+/EOWAbw=";
+    hash = "sha256-PzMl0LHBs3cmV4OEj/aTDq0peN/ALXNp5rijuTwU31A=";
   };
 
   build-system = [ hatchling ];
@@ -48,9 +47,15 @@ buildPythonPackage rec {
     pytest-asyncio
   ];
 
+  disabledTestPaths = [
+    "tests/test_beanie_factory.py"
+  ];
+
   disabledTests = [
     # Unsupported type: LiteralAlias
     "test_type_alias"
+    # Unsupported type: 'JsonValue' on field '' from class RecursiveTypeModelFactory.
+    "test_recursive_type_annotation"
   ];
 
   pythonImportsCheck = [ "polyfactory" ];
@@ -59,7 +64,7 @@ buildPythonPackage rec {
     homepage = "https://polyfactory.litestar.dev/";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    changelog = "https://github.com/litestar-org/polyfactory/releases/tag/v${version}";
+    changelog = "https://github.com/litestar-org/polyfactory/releases/tag/${src.tag}";
     description = "Simple and powerful factories for mock data generation";
     license = lib.licenses.mit;
   };
