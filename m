From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/44] python3Packages.openstackdocstheme: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:01 +0000
Message-ID: <580416.patch.63691a359aef@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/63691a359aef36d1a5270e549ee18220a45f253c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstackdocstheme/default.nix            | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
index 4f8a4b5a6deb..4effde446562 100644
--- a/pkgs/development/python-modules/openstackdocstheme/default.nix
+++ b/pkgs/development/python-modules/openstackdocstheme/default.nix
@@ -1,24 +1,32 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   dulwich,
   pbr,
   sphinx,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "openstackdocstheme";
   version = "3.6.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-U6+ltUGULIsyA0cD8gY5aR1FBI2meSb9vvUl3zV84NA=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "openstackdocstheme";
+    tag = finalAttrs.version;
+    hash = "sha256-Br8lY9kgWHQIm1Di2W7vVygVk/SRFOXottVHX8kZ9GA=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include openstackdocstheme *" > MANIFEST.in
+
     patchShebangs bin/
   '';
 
@@ -41,4 +49,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
