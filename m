From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/44] python3Packages.python-manilaclient: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:27 +0000
Message-ID: <580416.patch.6add6c81ce41@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/6add6c81ce4166f797feeb0a60f476b94656d6e9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-manilaclient/default.nix           | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-manilaclient/default.nix b/pkgs/development/python-modules/python-manilaclient/default.nix
index 07cb464ae267..e00258033535 100644
--- a/pkgs/development/python-modules/python-manilaclient/default.nix
+++ b/pkgs/development/python-modules/python-manilaclient/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   callPackage,
   debtcollector,
-  fetchPypi,
+  fetchFromGitHub,
   keystoneauth1,
   openstackdocstheme,
   osc-lib,
@@ -19,17 +19,26 @@
   sphinxcontrib-programoutput,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-manilaclient";
   version = "6.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_manilaclient";
-    inherit version;
-    hash = "sha256-ktc2Z6GsIKsINYjokStZdpvgcG8g+26YRewG09cnI9Q=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-manilaclient";
+    tag = finalAttrs.version;
+    hash = "sha256-UmH8nl6wrpQdfZOzef9bwbQ3sxIcvUL7H1juOsy4iQs=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include manilaclient *" > MANIFEST.in
+  '';
+
   build-system = [
     openstackdocstheme
     setuptools
@@ -59,7 +68,10 @@ buildPythonPackage rec {
     tests = callPackage ./tests.nix { };
   };
 
-  pythonImportsCheck = [ "manilaclient" ];
+  pythonImportsCheck = [
+    "manilaclient"
+    "manilaclient.common"
+  ];
 
   meta = {
     description = "Client library for OpenStack Manila API";
@@ -68,4 +80,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
