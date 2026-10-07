From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.pysma: 1.1.2 -> 1.1.9
Date: Wed, 07 Oct 2026 16:29:51 +0000
Message-ID: <571402.patch.c93d0659c2d8@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/c93d0659c2d8cf49fefc52b86d5aa4620bdf78cf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kellerza/pysma/blob/v1.1.9/CHANGELOG.md
---
 pkgs/development/python-modules/pysma/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysma/default.nix b/pkgs/development/python-modules/pysma/default.nix
index 7795900f8957..cb56c2626847 100644
--- a/pkgs/development/python-modules/pysma/default.nix
+++ b/pkgs/development/python-modules/pysma/default.nix
@@ -6,6 +6,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   jmespath,
+  modbus-connection,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -14,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysma";
-  version = "1.1.2";
+  version = "1.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kellerza";
     repo = "pysma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w+uOmFJkfT0speP5hCdWVwGUbyNlidwunsx3Z9O3X9Q=";
+    hash = "sha256-7KothJZkq2pZGDEvGoCoOvXUnVRMDihL3GXazIKI+cI=";
   };
 
   postPatch = ''
@@ -33,9 +34,10 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiohttp
-    attrs
     jmespath
-  ];
+    modbus-connection
+  ]
+  ++ modbus-connection.optional-dependencies.tmodbus;
 
   nativeCheckInputs = [
     aioresponses
