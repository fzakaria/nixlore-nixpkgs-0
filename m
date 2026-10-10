From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.enochecker-core: 0.10.0 -> 0.13.0
Date: Sat, 10 Oct 2026 11:50:46 +0000
Message-ID: <572461.patch.639117c06340@nixpkgs.nixlore.dev>
In-Reply-To: <572461@nixpkgs.nixlore.dev>
References: <572461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572461/commits/639117c0634041a481d212595a2695aef4f9e606
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/enowars/enochecker_core/compare/v0.10.0...v0.13.0

Changelog: https://github.com/enowars/enochecker_core/releases/tag/v0.13.0
---
 .../enochecker-core/default.nix               | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/enochecker-core/default.nix b/pkgs/development/python-modules/enochecker-core/default.nix
index 4eb42267036f..dfcf09ac8bab 100644
--- a/pkgs/development/python-modules/enochecker-core/default.nix
+++ b/pkgs/development/python-modules/enochecker-core/default.nix
@@ -1,30 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  pydantic,
+  pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "enochecker-core";
-  version = "0.10.0";
-  format = "setuptools";
+  version = "0.13.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "enochecker_core";
-    hash = "sha256-N41p2XRCp55rcPXLpA4rPIARsva/dQzK8qafjzXtavI=";
+  src = fetchFromGitHub {
+    owner = "enowars";
+    repo = "enochecker_core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bmEn+7bx4ZDqHqQKkTnUuBSuVZ6L0w6dZmWK0Po8zWk=";
   };
 
-  pythonImportsCheck = [ "enochecker_core" ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pydantic ];
 
-  # no tests upstream
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "enochecker_core" ];
 
   meta = {
     description = "Base library for enochecker libs";
     homepage = "https://github.com/enowars/enochecker_core";
-    changelog = "https://github.com/enowars/enochecker_core/releases/tag/v${version}";
+    changelog = "https://github.com/enowars/enochecker_core/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fwc ];
   };
-}
+})
