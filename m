From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/44] python3Packages.cliff: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:38:57 +0000
Message-ID: <580416.patch.fd52b1192fb4@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/fd52b1192fb422dfbfdeabe5496917acae3b1b62
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cliff/default.nix          | 27 ++++++++++++++-----
 .../python-modules/cliff/tests.nix            |  6 -----
 2 files changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index 9453f5266399..fb65f4c628ff 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   autopage,
   cmd2_4,
   openstackdocstheme,
@@ -13,16 +13,26 @@
   callPackage,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cliff";
   version = "4.16.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hTFK1JvWL5ClEJTU4xsctNO5L7g8s5Ne66AjbDKDnnU=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "cliff";
+    tag = finalAttrs.version;
+    hash = "sha256-YADr4oT2u/CavqD0Se7IvdHwPlbiGFNbhlnph/Vy5uQ=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include cliff *" > MANIFEST.in
+  '';
+
   build-system = [
     openstackdocstheme
     pbr
@@ -42,7 +52,10 @@ buildPythonPackage rec {
   # check in passthru.tests.pytest to escape infinite recursion with stestr
   doCheck = false;
 
-  pythonImportsCheck = [ "cliff" ];
+  pythonImportsCheck = [
+    "cliff"
+    "cliff.formatters"
+  ];
 
   passthru.tests = {
     pytest = callPackage ./tests.nix { };
@@ -54,4 +67,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/cliff/tests.nix b/pkgs/development/python-modules/cliff/tests.nix
index c085f459b28e..6a41a952225b 100644
--- a/pkgs/development/python-modules/cliff/tests.nix
+++ b/pkgs/development/python-modules/cliff/tests.nix
@@ -10,12 +10,6 @@ buildPythonPackage {
   inherit (cliff) version src;
   pyproject = false;
 
-  postPatch = ''
-    # only a small portion of the listed packages are actually needed for running the tests
-    # so instead of removing them one by one remove everything
-    rm test-requirements.txt
-  '';
-
   dontBuild = true;
   dontInstall = true;
 
