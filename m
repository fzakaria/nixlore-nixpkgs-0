From: "ElrohirGT" <elrohirgt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] feat: Added pytest check
Date: Sat, 09 Aug 2025 05:53:22 +0000
Message-ID: <432186.patch.a25d8c548f15@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186/commits/a25d8c548f15149e50fbb63694f2f542942be578
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openeo/default.nix         | 44 +++++++++++++++++--
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openeo/default.nix b/pkgs/development/python-modules/openeo/default.nix
index 01faf5da2d3d..fbd30665753c 100644
--- a/pkgs/development/python-modules/openeo/default.nix
+++ b/pkgs/development/python-modules/openeo/default.nix
@@ -1,10 +1,12 @@
 {
   lib,
-  # Build functions
   buildPythonPackage,
-  setuptools,
   fetchFromGitHub,
-  pythonAtLeast,
+  pythonRelaxDepsHook,
+
+  # build-system
+  setuptools,
+
   # Python deps
   requests,
   urllib3,
@@ -14,13 +16,22 @@
   pystac,
   deprecated,
   xarray,
+
+  # Tests
+  pytest,
+  httpretty,
+  geopandas,
+  dirty-equals,
+  mock,
+  time-machine,
+  requests-mock,
+  pystac-client
 }:
 
 buildPythonPackage rec {
   pname = "openeo";
   version = "0.43.0";
   pyproject = true;
-  disabled = pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "Open-EO";
@@ -29,6 +40,8 @@ buildPythonPackage rec {
     hash = "sha256-zeUASaj1XbcH8NE2+AalH8Jc0tocwotKwJ5QAtrf0kE=";
   };
 
+  # pythonRelaxDeps = [
+  # ];
   pythonRelaxDeps = true;
 
   build-system = [ setuptools ];
@@ -44,6 +57,29 @@ buildPythonPackage rec {
     xarray
   ];
 
+  nativeCheckInputs = [
+    pytest
+    httpretty
+    geopandas
+    dirty-equals
+    mock
+    time-machine
+    requests-mock
+  pystac-client
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    pytest
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "openeo"
+  ];
+
   meta = {
     changelog = "https://github.com/Open-EO/openeo-python-client/releases/tag/${src.tag}";
     description = "Python client API for OpenEO";
