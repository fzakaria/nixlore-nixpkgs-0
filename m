From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.pybids: 0.21.0 -> 0.22.0
Date: Tue, 18 Aug 2026 19:11:38 +0000
Message-ID: <554025.patch.0e8ea6b73dea@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/0e8ea6b73dea7cba010b92dfbb04cd03ef431649
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bids-standard/pybids/blob/0.22.0/CHANGELOG.rst
---
 .../python-modules/pybids/default.nix         | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pybids/default.nix b/pkgs/development/python-modules/pybids/default.nix
index 6adaa0bc65fc..d50efb0e6617 100644
--- a/pkgs/development/python-modules/pybids/default.nix
+++ b/pkgs/development/python-modules/pybids/default.nix
@@ -18,21 +18,21 @@
   versioneer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pybids";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bids-standard";
     repo = "pybids";
-    tag = version;
-    hash = "sha256-yCfEE142OQCfgKVJB2lw1Rweax1gakHPoD91SUtZpUs=";
+    tag = finalAttrs.version;
+    hash = "sha256-hbisFgi8Cs0BnTkytrBDPMIHO5sy2O3oJSB0FvOD9GY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
   '';
 
   pythonRelaxDeps = [
@@ -72,14 +72,19 @@ buildPythonPackage rec {
     # Regression associated with formulaic >= 0.6.0
     # (see https://github.com/bids-standard/pybids/issues/1000)
     "test_split"
+    #  ValueError: Failed to load BIDS schema...
+    "test_schema_version_parameter"
+    "test_entity_parsing_version_differences"
+    "test_motion_datatype_evolution"
+    "test_schema_version_metadata_differences"
   ];
 
   meta = {
     description = "Python tools for querying and manipulating BIDS datasets";
     homepage = "https://github.com/bids-standard/pybids";
-    changelog = "https://github.com/bids-standard/pybids/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/bids-standard/pybids/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ wegank ];
     mainProgram = "pybids";
   };
-}
+})
