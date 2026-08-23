From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.tomlkit: 0.15.0 -> 0.15.1
Date: Sun, 23 Aug 2026 23:50:39 +0000
Message-ID: <555900.patch.13d2ccfaafc6@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/13d2ccfaafc6b435d5bb6763b913a0402f812e08
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/tomlkit/compare/0.15.0...0.15.1

Changelog: https://github.com/python-poetry/tomlkit/blob/0.15.1/CHANGELOG.md
---
 .../python-modules/tomlkit/default.nix        | 33 +++++++++++++------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index b7407cceaf68..369dd8596e26 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   poetry-core,
@@ -9,16 +9,22 @@
   # tests
   pytestCheckHook,
   pyyaml,
+
+  # passthru.tests
+  remarshal,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tomlkit";
-  version = "0.15.0";
+  version = "0.15.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-fRqey6MIZjghGxOBTqeckN1U3RGZNWQ3bzqpInH1x6M=";
+  src = fetchFromGitHub {
+    owner = "python-poetry";
+    repo = "tomlkit";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-6zPz07MdVgXIgmsTK7Sic9cHouP/BR8KAR0dN1hUEjU=";
   };
 
   build-system = [ poetry-core ];
@@ -30,11 +36,18 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "tomlkit" ];
 
+  passthru.tests = {
+    inherit remarshal;
+  };
+
   meta = {
-    homepage = "https://github.com/sdispater/tomlkit";
-    changelog = "https://github.com/sdispater/tomlkit/blob/${version}/CHANGELOG.md";
+    homepage = "https://github.com/python-poetry/tomlkit";
+    changelog = "https://github.com/python-poetry/tomlkit/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "Style-preserving TOML library for Python";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jakewaksbaum ];
+    maintainers = with lib.maintainers; [
+      dotlambda
+      jakewaksbaum
+    ];
   };
-}
+})
