From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.readme-renderer: migrate to finalAttrs
Date: Sun, 23 Aug 2026 23:51:32 +0000
Message-ID: <555900.patch.8e5cbfaf7b50@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/8e5cbfaf7b50c5b299ab4f5a8b664f4f4a948eb2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/readme-renderer/default.nix  | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/readme-renderer/default.nix b/pkgs/development/python-modules/readme-renderer/default.nix
index 76d0ad206099..e4ad80da6d54 100644
--- a/pkgs/development/python-modules/readme-renderer/default.nix
+++ b/pkgs/development/python-modules/readme-renderer/default.nix
@@ -10,14 +10,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "readme-renderer";
   version = "45.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "readme_renderer";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-AwqPrHSQT4+6Ea0btpZOP3boltx+XnHxavGQyQVmltE=";
   };
 
@@ -29,9 +29,14 @@ buildPythonPackage rec {
     pygments
   ];
 
-  optional-dependencies.md = [ cmarkgfm ];
+  optional-dependencies = {
+    md = [ cmarkgfm ];
+  };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.md;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   disabledTests = [
     "test_rst_fixtures"
@@ -43,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for rendering readme descriptions";
     homepage = "https://github.com/pypa/readme_renderer";
-    changelog = "https://github.com/pypa/readme_renderer/releases/tag/${version}";
+    changelog = "https://github.com/pypa/readme_renderer/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
