From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vtherm-api: 0.6.2 -> 0.10.0
Date: Fri, 13 Nov 2026 17:44:32 +0000
Message-ID: <587776.patch.0f52863d1426@nixpkgs.nixlore.dev>
In-Reply-To: <587776@nixpkgs.nixlore.dev>
References: <587776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587776/commits/0f52863d1426a3aca71c1d96e48b6e7a3ca6be00
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmcollin78/vtherm_api/compare/0.6.2...0.10.0

Changelog: https://github.com/jmcollin78/vtherm_api/releases/tag/0.10.0
---
 .../python-modules/vtherm-api/default.nix          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vtherm-api/default.nix b/pkgs/development/python-modules/vtherm-api/default.nix
index 5bbf2a1c125d..c536786e97bb 100644
--- a/pkgs/development/python-modules/vtherm-api/default.nix
+++ b/pkgs/development/python-modules/vtherm-api/default.nix
@@ -6,12 +6,13 @@
   pytest-asyncio,
   pytestCheckHook,
   python,
+  pyprojectVersionPatchHook,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "vtherm-api";
-  version = "0.6.2";
+  version = "0.10.0";
   pyproject = true;
 
   disabled = python.version != home-assistant.python3Packages.python.version;
@@ -20,9 +21,13 @@ buildPythonPackage (finalAttrs: {
     owner = "jmcollin78";
     repo = "vtherm_api";
     tag = finalAttrs.version;
-    hash = "sha256-XiomlTJz7+9yjdfc/1BszMmBWizD5ZzGxBNcPnUDFkA=";
+    hash = "sha256-GWQILIHE8YbklwEhZz711RU4Y9GGla6z2ywJAkIyWlw=";
   };
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
@@ -31,6 +36,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # checks wrong version number
+    "tests/test_package.py::test_package_exports_algorithm_plugin_api"
+  ];
+
   pythonImportsCheck = [ "vtherm_api" ];
 
   meta = {
