From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/44] python3Packages.os-service-types: build from source
Date: Thu, 29 Oct 2026 07:39:16 +0000
Message-ID: <580416.patch.229d73ca4e84@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/229d73ca4e84ffb7d85d1b6b1cb1089a3a224790
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-service-types/default.nix              | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
index 2f1096ab283e..2e04ddf18573 100644
--- a/pkgs/development/python-modules/os-service-types/default.nix
+++ b/pkgs/development/python-modules/os-service-types/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   callPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pbr,
   typing-extensions,
 }:
@@ -12,21 +12,31 @@ buildPythonPackage (finalAttrs: {
   version = "1.9.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "os_service_types";
-    inherit (finalAttrs) version;
-    hash = "sha256-Hy5ftx0fb0/zHYmSZ08jaEZbwvJc2UAYAVw92/xcYX8=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "os-service-types";
+    tag = finalAttrs.version;
+    hash = "sha256-odTaEbu9ivcmcxR6KDiyv3TiooARSD8rE9xYZ9ww7lI=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   postPatch = ''
     # only a small portion of the listed packages are actually needed for running the tests
     # so instead of removing them one by one remove everything
     rm test-requirements.txt
+
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include os_service_types *" > MANIFEST.in
   '';
 
   build-system = [ pbr ];
 
-  dependencies = [ typing-extensions ];
+  dependencies = [
+    pbr
+    typing-extensions
+  ];
 
   # check in passthru.tests.pytest to escape infinite recursion with other oslo components
   doCheck = false;
@@ -35,7 +45,10 @@ buildPythonPackage (finalAttrs: {
     tests = callPackage ./tests.nix { };
   };
 
-  pythonImportsCheck = [ "os_service_types" ];
+  pythonImportsCheck = [
+    "os_service_types"
+    "os_service_types.data"
+  ];
 
   meta = {
     description = "Python library for consuming OpenStack service-types-authority data";
