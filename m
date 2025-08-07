From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.smpclient: 4.5.0 -> 5.0.0
Date: Thu, 07 Aug 2025 22:22:24 +0000
Message-ID: <431861.patch.22772f8d697b@nixpkgs.nixlore.dev>
In-Reply-To: <431861@nixpkgs.nixlore.dev>
References: <431861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431861/commits/22772f8d697b19de42bd9b5ebe71bf2e3476bac6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/intercreate/smpclient/releases/tag/5.0.0
---
 .../python-modules/smpclient/default.nix      | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
index a9a7210b8b7c..2e339d7e3f33 100644
--- a/pkgs/development/python-modules/smpclient/default.nix
+++ b/pkgs/development/python-modules/smpclient/default.nix
@@ -1,31 +1,35 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
   async-timeout,
   bleak,
+  buildPythonPackage,
+  fetchFromGitHub,
   intelhex,
+  poetry-core,
+  poetry-dynamic-versioning,
   pyserial,
-  smp,
   pytest-asyncio,
   pytestCheckHook,
+  smp,
 }:
 
 buildPythonPackage rec {
   pname = "smpclient";
-  version = "4.5.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "intercreate";
     repo = "smpclient";
     tag = version;
-    hash = "sha256-Z0glcCy3JsL45iT8Q82Vtxozi3hv6xaRJvJ3BkHX4PQ=";
+    hash = "sha256-NQRVEvi/B+KdhPIzw8pm22uXpYPkoaatkCNFnEcibzo=";
   };
 
+  pythonRelaxDeps = [ "smp" ];
+
   build-system = [
     poetry-core
+    poetry-dynamic-versioning
   ];
 
   dependencies = [
@@ -41,13 +45,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonRelaxDeps = [
-    "smp"
-  ];
-
-  pythonImportsCheck = [
-    "smpclient"
-  ];
+  pythonImportsCheck = [ "smpclient" ];
 
   meta = {
     description = "Simple Management Protocol (SMP) Client for remotely managing MCU firmware";
