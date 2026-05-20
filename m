From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.msgraph-core: 1.3.8 -> 1.4.0
Date: Wed, 20 May 2026 15:52:05 +0000
Message-ID: <522284.patch.108197f00575@nixpkgs.nixlore.dev>
In-Reply-To: <522284@nixpkgs.nixlore.dev>
References: <522284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522284/commits/108197f00575caab706d6e0a837b461985fd2e67
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoftgraph/msgraph-sdk-python-core/compare/v1.3.8...v1.4.0

Changelog: https://github.com/microsoftgraph/msgraph-sdk-python-core/releases/tag/v1.4.0
---
 .../python-modules/msgraph-core/default.nix         | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/msgraph-core/default.nix b/pkgs/development/python-modules/msgraph-core/default.nix
index 505fe1d374d4..58ad118486c1 100644
--- a/pkgs/development/python-modules/msgraph-core/default.nix
+++ b/pkgs/development/python-modules/msgraph-core/default.nix
@@ -10,20 +10,20 @@
   microsoft-kiota-http,
   microsoft-kiota-serialization-json,
   azure-identity,
+  pytest-asyncio,
   pytestCheckHook,
-  responses,
 }:
 
 buildPythonPackage rec {
   pname = "msgraph-core";
-  version = "1.3.8";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoftgraph";
     repo = "msgraph-sdk-python-core";
     tag = "v${version}";
-    hash = "sha256-6M1C2Y0jYec/yKjigtbaaZiEL23csQAFtuUVMTlaiXk=";
+    hash = "sha256-1fgLW6tpaDMOIaAU92ty9JYx/bZxDs4VjNPDCPIze/A=";
   };
 
   build-system = [ setuptools ];
@@ -39,18 +39,13 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     azure-identity
     microsoft-kiota-serialization-json
+    pytest-asyncio
     pytestCheckHook
     python-dotenv
-    responses
   ];
 
   pythonImportsCheck = [ "msgraph_core" ];
 
-  disabledTestPaths = [
-    # client_id should be the id of a Microsoft Entra application
-    "tests/tasks/test_page_iterator.py"
-  ];
-
   meta = {
     description = "Core component of the Microsoft Graph Python SDK";
     homepage = "https://github.com/microsoftgraph/msgraph-sdk-python-core";
