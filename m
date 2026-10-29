From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/44] python3Packages.python-magnumclient: use finalAttrs
Date: Thu, 29 Oct 2026 07:39:26 +0000
Message-ID: <580416.patch.d16c8df6f2d9@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/d16c8df6f2d9fa8567509587fedaac5532f20b5d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-magnumclient/default.nix           | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-magnumclient/default.nix b/pkgs/development/python-modules/python-magnumclient/default.nix
index dfbfbb4e89b2..77e53a1e44d5 100644
--- a/pkgs/development/python-modules/python-magnumclient/default.nix
+++ b/pkgs/development/python-modules/python-magnumclient/default.nix
@@ -27,7 +27,7 @@
   testtools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-magnumclient";
   version = "4.10.0";
   pyproject = true;
@@ -35,11 +35,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-magnumclient";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-kOnx2Fsx6WK7Z3z7O6so1LOjjyPiEB0jDFzOl7WlMS0=";
   };
 
-  env.PBR_VERSION = version;
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
 
   nativeBuildInputs = [
     openstackdocstheme
@@ -48,6 +49,11 @@ buildPythonPackage rec {
 
   sphinxBuilders = [ "man" ];
 
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include magnumclient *" > MANIFEST.in
+  '';
+
   build-system = [
     pbr
     setuptools
@@ -78,7 +84,11 @@ buildPythonPackage rec {
     testtools
   ];
 
-  pythonImportsCheck = [ "magnumclient" ];
+  pythonImportsCheck = [
+    "magnumclient"
+    "magnumclient.common"
+    "magnumclient.v1"
+  ];
 
   meta = {
     homepage = "https://github.com/openstack/python-magnumclient";
@@ -87,4 +97,4 @@ buildPythonPackage rec {
     mainProgram = "magnum";
     teams = [ lib.teams.openstack ];
   };
-}
+})
