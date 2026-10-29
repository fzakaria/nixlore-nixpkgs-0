From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/44] python3Packages.oslo-utils: build from source
Date: Thu, 29 Oct 2026 07:39:14 +0000
Message-ID: <580416.patch.c659e644dada@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/c659e644dada9095d13ac522f01462bcf7adee02
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-utils/default.nix     | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
index 69a859300793..70cce4de6805 100644
--- a/pkgs/development/python-modules/oslo-utils/default.nix
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   pbr,
@@ -39,17 +39,24 @@ buildPythonPackage (finalAttrs: {
   version = "10.2.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "oslo_utils";
-    inherit (finalAttrs) version;
-    hash = "sha256-uoOd6iwetBXj7hUcTMaI9S4oP1m8H3fMhnchkKizQlk=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "oslo.utils";
+    tag = finalAttrs.version;
+    hash = "sha256-0Q8gKL7h9IF9K6wH8yF4J+g6KYqS9tAcXLkIJSkmbG8=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   postPatch =
     let
       soext = stdenv.hostPlatform.extensions.sharedLibrary;
     in
     ''
+      # pbr needs git to ship subpackages and package data
+      echo "recursive-include oslo_utils *" > MANIFEST.in
+
       substituteInPlace oslo_utils/secretutils.py \
         --replace-fail "ctypes.util.find_library(\"crypt\")" '"${lib.getLib libxcrypt-legacy}/lib/libcrypt${soext}"'
 
@@ -101,7 +108,10 @@ buildPythonPackage (finalAttrs: {
     "oslo_utils.tests.test_eventletutils.EventletUtilsTest.test_event_set_clear_timeout"
   ];
 
-  pythonImportsCheck = [ "oslo_utils" ];
+  pythonImportsCheck = [
+    "oslo_utils"
+    "oslo_utils.imageutils"
+  ];
 
   meta = {
     description = "Oslo Utility library";
