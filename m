From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] python3Packages.os-client-config: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:03 +0000
Message-ID: <580416.patch.209d4cf3a421@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/209d4cf3a421c0a494a85e24af6a7e2072af27d3
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-client-config/default.nix              | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
index 5b6b590564fa..2a62fac9a810 100644
--- a/pkgs/development/python-modules/os-client-config/default.nix
+++ b/pkgs/development/python-modules/os-client-config/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchpatch,
-  fetchPypi,
+  fetchFromGitHub,
   fixtures,
   jsonschema,
   openstacksdk,
@@ -16,17 +16,21 @@
   testtools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "os-client-config";
   version = "2.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "os_client_config";
-    inherit version;
-    hash = "sha256-4WomDy/VAK8U8Ve5t7fWkpLOg7D4pGHsaM5qikKWfL0=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "os-client-config";
+    tag = finalAttrs.version;
+    hash = "sha256-nVaL5w3ZrBTxK0BBNYjpr7Ssb9Wa3qO3jjW84oB553I=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   patches = [
     # Replace deprecated assertItemsEqual
     (fetchpatch {
@@ -35,6 +39,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include os_client_config *" > MANIFEST.in
+  '';
+
   build-system = [
     pbr
     setuptools
@@ -64,4 +73,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
