From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.python-awair: 0.2.4 -> 0.2.5
Date: Fri, 21 Nov 2025 23:27:14 +0000
Message-ID: <463875.patch.43ea47d605d0@nixpkgs.nixlore.dev>
In-Reply-To: <463875@nixpkgs.nixlore.dev>
References: <463875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463875/commits/43ea47d605d065f76179490c12dfc6ba13db7f27
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ahayworth/python_awair/compare/0.2.4...0.2.5

Changelog: https://github.com/ahayworth/python_awair/releases/tag/0.2.5
---
 .../python-modules/python-awair/default.nix   | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/python-awair/default.nix b/pkgs/development/python-modules/python-awair/default.nix
index 21d946e89d62..d4a04a62a4f0 100644
--- a/pkgs/development/python-modules/python-awair/default.nix
+++ b/pkgs/development/python-modules/python-awair/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  pytest-asyncio,
   pytest-aiohttp,
   pytestCheckHook,
   pythonOlder,
@@ -13,39 +14,37 @@
 
 buildPythonPackage rec {
   pname = "python-awair";
-  version = "0.2.4";
-  format = "pyproject";
-  disabled = pythonOlder "3.6";
+  version = "0.2.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ahayworth";
     repo = "python_awair";
-    rev = version;
-    hash = "sha256-zdZyA6adM4bfEYupdZl7CzMjwyfRkQBrntNh0MusynE=";
+    tag = version;
+    hash = "sha256-ZET24T6MeCPPL1V84538U6Fb/ZVGv1hwcdTQi3Q+yMY=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     voluptuous
   ];
 
-  # Failed: async def functions are not natively supported.
-  doCheck = false;
-
   nativeCheckInputs = [
     pytest-aiohttp
+    pytest-asyncio
     pytestCheckHook
     vcrpy
   ];
 
   pythonImportsCheck = [ "python_awair" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/ahayworth/python_awair/releases/tag/${src.tag}";
     description = "Python library for the Awair API";
     homepage = "https://github.com/ahayworth/python_awair";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
