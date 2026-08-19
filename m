From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datamodeldict: 0.9.9 -> 0.9.10
Date: Wed, 19 Aug 2026 22:26:57 +0000
Message-ID: <554498.patch.6c6675587653@nixpkgs.nixlore.dev>
In-Reply-To: <554498@nixpkgs.nixlore.dev>
References: <554498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554498/commits/6c66755876532d655b29da6f40fc2ed901f4baa7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usnistgov/DataModelDict/compare/v0.9.9...v0.9.10

Changelog: https://github.com/usnistgov/DataModelDict/releases/tag/v0.9.10
---
 .../python-modules/datamodeldict/default.nix  | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/datamodeldict/default.nix b/pkgs/development/python-modules/datamodeldict/default.nix
index 60482b01e9d5..1e6a85a5292e 100644
--- a/pkgs/development/python-modules/datamodeldict/default.nix
+++ b/pkgs/development/python-modules/datamodeldict/default.nix
@@ -1,32 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  pytestCheckHook,
+  uv-build,
   xmltodict,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "datamodeldict";
-  version = "0.9.9";
-  format = "setuptools";
+  version = "0.9.10";
+  pyproject = true;
 
-  src = fetchPypi {
-    pname = "DataModelDict";
-    inherit version;
-    hash = "sha256-DadBRsc8qEu9PWgMNllGS2ESKL7kgBLDhg4yDr87WRk=";
+  src = fetchFromGitHub {
+    owner = "usnistgov";
+    repo = "DataModelDict";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4tyf3zlzxbtHkvADP+Kmw3/XMugAGi4FNO0qM16m8DU=";
   };
 
-  propagatedBuildInputs = [ xmltodict ];
+  build-system = [ uv-build ];
 
-  # no tests
-  doCheck = false;
+  dependencies = [ xmltodict ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "DataModelDict" ];
 
   meta = {
     description = "Class allowing for data models equivalently represented as Python dictionaries, JSON, and XML";
     homepage = "https://github.com/usnistgov/DataModelDict/";
+    changelog = "https://github.com/usnistgov/DataModelDict/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
