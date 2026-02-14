From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.todoist-api-python: 2.1.7 -> 3.2.0
Date: Sat, 14 Feb 2026 19:08:20 +0000
Message-ID: <490477.patch.e8bb02eb8ae7@nixpkgs.nixlore.dev>
In-Reply-To: <490477@nixpkgs.nixlore.dev>
References: <490477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490477/commits/e8bb02eb8ae756783b890ab6a87da32a219a5ae6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Doist/todoist-api-python/blob/v3.2.0/CHANGELOG.md

This commit was automatically generated using update-python-libraries.
---
 .../todoist-api-python/default.nix             | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/todoist-api-python/default.nix b/pkgs/development/python-modules/todoist-api-python/default.nix
index c832320646c8..f1434ebd4f9a 100644
--- a/pkgs/development/python-modules/todoist-api-python/default.nix
+++ b/pkgs/development/python-modules/todoist-api-python/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  annotated-types,
   buildPythonPackage,
+  dataclass-wizard,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
@@ -12,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "todoist-api-python";
-  version = "2.1.7";
+  version = "3.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,12 +23,16 @@ buildPythonPackage rec {
     owner = "Doist";
     repo = "todoist-api-python";
     tag = "v${version}";
-    hash = "sha256-qOb9qAwjQ0MqR+mdNEkt7W8SiBhZ8gRf01TsHDkLPS4=";
+    hash = "sha256-rdXYAPCs3PSIFfpBKMfNNRUOJJK5Y/IzY5bmhxTm4zw=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
-  dependencies = [ requests ];
+  dependencies = [
+    annotated-types
+    dataclass-wizard
+    requests
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -39,7 +45,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library for the Todoist REST API";
     homepage = "https://github.com/Doist/todoist-api-python";
-    changelog = "https://github.com/Doist/todoist-api-python/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/Doist/todoist-api-python/blob/${src.tag}/CHANGELOG.md";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ fab ];
   };
