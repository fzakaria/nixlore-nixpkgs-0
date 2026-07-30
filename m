From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mapclassify: 2.10.0 -> 2.10.0-unstable-2026-07-20
Date: Thu, 30 Jul 2026 06:22:17 +0000
Message-ID: <547316.patch.ce5d465e4357@nixpkgs.nixlore.dev>
In-Reply-To: <547316@nixpkgs.nixlore.dev>
References: <547316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547316/commits/ce5d465e4357fa40ef100d46f9884e603276f971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c248348cfa74195d534db7dec42418cefaf0d38)
---
 .../python-modules/mapclassify/default.nix         | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mapclassify/default.nix b/pkgs/development/python-modules/mapclassify/default.nix
index 3700e9a85473..1821ebe8f77a 100644
--- a/pkgs/development/python-modules/mapclassify/default.nix
+++ b/pkgs/development/python-modules/mapclassify/default.nix
@@ -16,20 +16,24 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "mapclassify";
-  version = "2.10.0";
+  version = "2.10.0-unstable-2026-07-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysal";
     repo = "mapclassify";
-    tag = "v${version}";
-    hash = "sha256-OQpDrxa0zRPDAdyS6KP5enb/JZwbYoXTV8kUijV3tNM=";
+    rev = "e8d0550986742de3a4aca6e4e590dfc48d384f0f";
+    # tag = "v${version}";
+    hash = "sha256-UIPMOdDh4sfcFzDqWE70krMywPgXEUOqvPXU73wJQuM=";
   };
 
   build-system = [ setuptools-scm ];
 
+  # Temporary workaround, supply a PEP 440 compliant version
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "2.10.0.dev20260720";
+
   propagatedBuildInputs = [
     networkx
     numpy
@@ -91,7 +95,7 @@ buildPythonPackage rec {
   meta = {
     description = "Classification Schemes for Choropleth Maps";
     homepage = "https://pysal.org/mapclassify/";
-    changelog = "https://github.com/pysal/mapclassify/releases/tag/${src.tag}";
+    #changelog = "https://github.com/pysal/mapclassify/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.geospatial ];
   };
