From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nominal: update *-api and *-api-protos to 0.1072.2
Date: Wed, 21 Jan 2026 15:38:23 +0000
Message-ID: <482317.patch.f33d60fb70b8@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/f33d60fb70b8794772563691feb15421c1bc69f9
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nominal-api-protos/default.nix            | 20 ++++++++++++++-----
 .../python-modules/nominal-api/default.nix    |  8 +++++---
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
index 0c39ac7fd383..877ee6ba7743 100644
--- a/pkgs/development/python-modules/nominal-api-protos/default.nix
+++ b/pkgs/development/python-modules/nominal-api-protos/default.nix
@@ -2,25 +2,35 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  grpcio,
+  grpcio-tools,
   setuptools,
   protobuf,
 }:
 
+# Nominal packages should be updated together
+# to ensure compatibility.
+# nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "nominal-api-protos";
-  version = "0.806.0";
+  version = "0.1072.2";
   pyproject = true;
 
-  # nixpkgs-update: no auto update
   src = fetchPypi {
     inherit version;
     pname = "nominal_api_protos";
-    hash = "sha256-wbMGgW3YYX+MVc525rH6pOk72H7NlmiyEJiFtz+Osoo=";
+    hash = "sha256-8qo5ZL/mxhdILGfeFx3UUoWrHWSu0Dol1MclGjQEMTw=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    grpcio-tools
+    setuptools
+  ];
 
-  dependencies = [ protobuf ];
+  dependencies = [
+    grpcio
+    protobuf
+  ];
 
   pythonImportsCheck = [ "nominal_api_protos" ];
 
diff --git a/pkgs/development/python-modules/nominal-api/default.nix b/pkgs/development/python-modules/nominal-api/default.nix
index fb5a51f4cfa1..e751c42e7f40 100644
--- a/pkgs/development/python-modules/nominal-api/default.nix
+++ b/pkgs/development/python-modules/nominal-api/default.nix
@@ -7,16 +7,18 @@
   conjure-python-client,
 }:
 
+# Nominal packages should be updated together
+# to ensure compatibility.
+# nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "nominal-api";
-  version = "0.806.0";
+  version = "0.1072.2";
   pyproject = true;
 
-  # nixpkgs-update: no auto update
   src = fetchPypi {
     inherit version;
     pname = "nominal_api";
-    hash = "sha256-V9zncQFNBi3MtgBHmwY4SoSgI9cjQuBt90PeRHjaXsw=";
+    hash = "sha256-3LwZRIwIpoaVRaa1R0TGXv187YRdm4uVVrA8zj01dgI=";
   };
 
   build-system = [ setuptools ];
