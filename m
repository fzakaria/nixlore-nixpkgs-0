From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/44] python3Packages.python-cinderclient: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:21 +0000
Message-ID: <580416.patch.3dcb42705c6e@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/3dcb42705c6e8a6b50689dd5754e6eeece145b17
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-cinderclient/default.nix           | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index 1fc425720875..e3c2efe90d8d 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   ddt,
   keystoneauth1,
   openstackdocstheme,
@@ -20,17 +20,21 @@
   stevedore,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-cinderclient";
   version = "9.10.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_cinderclient";
-    inherit version;
-    hash = "sha256-+4Vub0OCpMhNgvAEFePGZRS3PhLZRnmTUYK6T4ZRCRY=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-cinderclient";
+    tag = finalAttrs.version;
+    hash = "sha256-TbGDp/N8+Ro5ShSgPfSIA9a0k8Zf2l3E74EWLG1Ko9Q=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   nativeBuildInputs = [
     openstackdocstheme
     reno
@@ -39,6 +43,11 @@ buildPythonPackage rec {
 
   sphinxBuilders = [ "man" ];
 
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include cinderclient *" > MANIFEST.in
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -59,7 +68,10 @@ buildPythonPackage rec {
     stestrCheckHook
   ];
 
-  pythonImportsCheck = [ "cinderclient" ];
+  pythonImportsCheck = [
+    "cinderclient"
+    "cinderclient.apiclient"
+  ];
 
   meta = {
     description = "OpenStack Block Storage API Client Library";
@@ -68,4 +80,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
