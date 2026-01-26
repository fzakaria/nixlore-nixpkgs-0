From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyvers: 0.1.0 -> 0.2.2
Date: Mon, 26 Jan 2026 14:13:02 +0000
Message-ID: <484032.patch.45cb6642dc16@nixpkgs.nixlore.dev>
In-Reply-To: <484032@nixpkgs.nixlore.dev>
References: <484032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484032/commits/45cb6642dc16e56e86ece2cb28c8b73910024c81
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vmoens/pyvers/compare/v0.1.0...v0.2.2

Changelog: https://github.com/vmoens/pyvers/blob/refs/tags/v0.2.2/CHANGELOG.md
---
 .../python-modules/pyvers/default.nix         | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyvers/default.nix b/pkgs/development/python-modules/pyvers/default.nix
index 972abed60503..168bc437b175 100644
--- a/pkgs/development/python-modules/pyvers/default.nix
+++ b/pkgs/development/python-modules/pyvers/default.nix
@@ -6,9 +6,6 @@
   # build-system
   poetry-core,
 
-  # dependencies
-  packaging,
-
   # tests
   jax,
   numpy,
@@ -16,26 +13,22 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyvers";
-  version = "0.1.0";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vmoens";
     repo = "pyvers";
-    tag = "v${version}";
-    hash = "sha256-BUUfb0vI1r/VV5aF9gmqnXGOIWQfBJ98MrcF/IH5CEs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VKNwhxyc1f7tyJO7JyBNELlZwVv6U2N8ye0OYFN/nmc=";
   };
 
   build-system = [
     poetry-core
   ];
 
-  dependencies = [
-    packaging
-  ];
-
   pythonImportsCheck = [ "pyvers" ];
 
   nativeCheckInputs = [
@@ -48,8 +41,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for dynamic dispatch based on module versions and backends";
     homepage = "https://github.com/vmoens/pyvers";
-    changelog = "https://github.com/vmoens/pyvers/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/vmoens/pyvers/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
