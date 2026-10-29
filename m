From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/44] python3Packages.osprofiler: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:15 +0000
Message-ID: <580416.patch.aebdfd484af5@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/aebdfd484af5e6acdcec71c9d7d05227dee0e907
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osprofiler/default.nix     | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/osprofiler/default.nix b/pkgs/development/python-modules/osprofiler/default.nix
index 8e480eabcc73..bf99b6fcbade 100644
--- a/pkgs/development/python-modules/osprofiler/default.nix
+++ b/pkgs/development/python-modules/osprofiler/default.nix
@@ -4,7 +4,7 @@
   ddt,
   docutils,
   elasticsearch,
-  fetchPypi,
+  fetchFromGitHub,
   netaddr,
   opentelemetry-exporter-otlp,
   opentelemetry-sdk,
@@ -21,16 +21,26 @@
   webob,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "osprofiler";
   version = "4.4.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-bgjffu9q/A0tAngT1A5DyyKPDrPrNEHWFJXCgA6/oyA=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "osprofiler";
+    tag = finalAttrs.version;
+    hash = "sha256-igWYNdGusfEPagzmmoh0lnO1bHn63loxGXm76UVWJZs=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include osprofiler *" > MANIFEST.in
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -55,7 +65,10 @@ buildPythonPackage rec {
     stestrCheckHook
   ];
 
-  pythonImportsCheck = [ "osprofiler" ];
+  pythonImportsCheck = [
+    "osprofiler"
+    "osprofiler.drivers"
+  ];
 
   meta = {
     description = "OpenStack Library to profile request between all involved services";
@@ -64,4 +77,4 @@ buildPythonPackage rec {
     mainProgram = "osprofiler";
     teams = [ lib.teams.openstack ];
   };
-}
+})
