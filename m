From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.procmon-parser: 0.3.13 -> 0.4.0
Date: Fri, 04 Sep 2026 23:41:05 +0000
Message-ID: <560040.patch.9d4511fe2ce3@nixpkgs.nixlore.dev>
In-Reply-To: <560040@nixpkgs.nixlore.dev>
References: <560040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560040/commits/9d4511fe2ce3cb050fb0426e371b4bf1fcbeb56a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eronnen/procmon-parser/compare/v0.3.13...v0.4.0

Changelog: https://github.com/eronnen/procmon-parser/releases/tag/v0.4.0
---
 .../python-modules/procmon-parser/default.nix | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/procmon-parser/default.nix b/pkgs/development/python-modules/procmon-parser/default.nix
index 12fc4fdc6ae7..9b5e9a1cadb1 100644
--- a/pkgs/development/python-modules/procmon-parser/default.nix
+++ b/pkgs/development/python-modules/procmon-parser/default.nix
@@ -3,31 +3,32 @@
   buildPythonPackage,
   construct,
   fetchFromGitHub,
+  hatchling,
   pytestCheckHook,
   python-dateutil,
-  six,
+  rich,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "procmon-parser";
-  version = "0.3.13";
-  format = "setuptools";
+  version = "0.4.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eronnen";
     repo = "procmon-parser";
-    tag = "v${version}";
-    hash = "sha256-XkMf3MQK4WFRLl60XHDG/j2gRHAiz7XL9MmC6SRg9RE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hM+/sdW/H8QVt5kckAP1M96nn6mJmV8oWVl9RsjDf88=";
   };
 
-  propagatedBuildInputs = [
-    construct
-    six
-  ];
+  build-system = [ hatchling ];
+
+  dependencies = [ construct ];
 
   nativeCheckInputs = [
     pytestCheckHook
     python-dateutil
+    rich
   ];
 
   pythonImportsCheck = [ "procmon_parser" ];
@@ -35,8 +36,8 @@ buildPythonPackage rec {
   meta = {
     description = "Parser to process monitor file formats";
     homepage = "https://github.com/eronnen/procmon-parser/";
-    changelog = "https://github.com/eronnen/procmon-parser/releases/tag/v${version}";
+    changelog = "https://github.com/eronnen/procmon-parser/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
