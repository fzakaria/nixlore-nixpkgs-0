From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/44] python3Packages.python-octaviaclient: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:30 +0000
Message-ID: <580416.patch.6515469e3dae@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/6515469e3daecb4377c6ebde38ccf4974469e821
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-octaviaclient/default.nix           | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-octaviaclient/default.nix b/pkgs/development/python-modules/python-octaviaclient/default.nix
index 0ee68d148126..3569d45ee37e 100644
--- a/pkgs/development/python-modules/python-octaviaclient/default.nix
+++ b/pkgs/development/python-modules/python-octaviaclient/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   cliff,
-  fetchPypi,
+  fetchFromGitHub,
   keystoneauth1,
   openstackdocstheme,
   osc-lib,
@@ -16,17 +16,21 @@
   callPackage,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-octaviaclient";
   version = "3.15.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_octaviaclient";
-    inherit version;
-    hash = "sha256-sJkCRjQ4b6JDtFVP1ex5lssC3zN8bcQTpKP/hHWuqjs=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-octaviaclient";
+    tag = finalAttrs.version;
+    hash = "sha256-fVDz+fJjacvwY3+BeddQ8DPxtHd72rmTB24UIWhjtaU=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   # NOTE(vinetos): This explicit dependency is removed to avoid infinite recursion
   pythonRemoveDeps = [ "python-openstackclient" ];
 
@@ -65,4 +69,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
