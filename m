From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/44] python3Packages.debtcollector: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:38:58 +0000
Message-ID: <580416.patch.8a5b8a0dea73@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/8a5b8a0dea739ff8ac9b77dfa32720c55b89b9be
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/debtcollector/default.nix  | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
index bdf9049c95e3..137a69a87cc4 100644
--- a/pkgs/development/python-modules/debtcollector/default.nix
+++ b/pkgs/development/python-modules/debtcollector/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   openstackdocstheme,
   pbr,
   setuptools,
@@ -10,16 +10,26 @@
   callPackage,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "debtcollector";
   version = "3.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-J4pFYIzxbnnArhCFHYaRhca3j4ZhDfjyekUaGMH+xzI=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "debtcollector";
+    tag = finalAttrs.version;
+    hash = "sha256-q5A7ZIPMELEIyK7TYL+Eipy1R/h8S6RwIYwgn/Vbzc8=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include debtcollector *" > MANIFEST.in
+  '';
+
   build-system = [
     openstackdocstheme
     pbr
@@ -40,7 +50,10 @@ buildPythonPackage rec {
     tests = callPackage ./tests.nix { };
   };
 
-  pythonImportsCheck = [ "debtcollector" ];
+  pythonImportsCheck = [
+    "debtcollector"
+    "debtcollector.fixtures"
+  ];
 
   meta = {
     description = "Collection of Python deprecation patterns and strategies that help you collect your technical debt in a non-destructive manner";
@@ -48,4 +61,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
