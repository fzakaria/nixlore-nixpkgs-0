From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/44] python3Packages.oslo-serialization: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:12 +0000
Message-ID: <580416.patch.6c0d8f347834@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/6c0d8f347834ead269a3713b0913b9564a68eea9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oslo-serialization/default.nix            | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-serialization/default.nix b/pkgs/development/python-modules/oslo-serialization/default.nix
index 16972f780318..e0f3d2853b18 100644
--- a/pkgs/development/python-modules/oslo-serialization/default.nix
+++ b/pkgs/development/python-modules/oslo-serialization/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   msgpack,
   oslo-utils,
   oslotest,
@@ -10,17 +10,26 @@
   stestrCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "oslo-serialization";
   version = "5.11.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "oslo_serialization";
-    inherit version;
-    hash = "sha256-gyboWoCFbBBoAHQj/Pb+Kd0v5Xoy9dh//wEgtVW0tnw=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "oslo.serialization";
+    tag = finalAttrs.version;
+    hash = "sha256-hvttFwF+onEa7tWqPKTSh3ua9SRSlW4+JVOuLihFzWc=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include oslo_serialization *" > MANIFEST.in
+  '';
+
   build-system = [
     pbr
     setuptools
@@ -36,7 +45,10 @@ buildPythonPackage rec {
     stestrCheckHook
   ];
 
-  pythonImportsCheck = [ "oslo_serialization" ];
+  pythonImportsCheck = [
+    "oslo_serialization"
+    "oslo_serialization.serializer"
+  ];
 
   meta = {
     description = "Oslo Serialization library";
@@ -44,4 +56,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
