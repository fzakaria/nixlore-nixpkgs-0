From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xsdata-pydantic: cleanup
Date: Tue, 03 Feb 2026 22:45:15 +0000
Message-ID: <486730.patch.48c0ef10b481@nixpkgs.nixlore.dev>
In-Reply-To: <486730@nixpkgs.nixlore.dev>
References: <486730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486730/commits/48c0ef10b481d983ddfea113d6779606ab75a87f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xsdata-pydantic/default.nix               | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/xsdata-pydantic/default.nix b/pkgs/development/python-modules/xsdata-pydantic/default.nix
index 9a1c3774c193..93e2a0269543 100644
--- a/pkgs/development/python-modules/xsdata-pydantic/default.nix
+++ b/pkgs/development/python-modules/xsdata-pydantic/default.nix
@@ -2,18 +2,24 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  pytestCheckHook,
-  xsdata,
+
+  # dependencies
   pydantic,
+  xsdata,
+
+  # tests
   click,
   click-default-group,
-  jinja2,
   docformatter,
+  jinja2,
+  pytestCheckHook,
   toposort,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xsdata-pydantic";
   version = "24.5";
   pyproject = true;
@@ -21,15 +27,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tefra";
     repo = "xsdata-pydantic";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ExgAXQRNfGQRSZdMuWc8ldJPqz+3c4Imgu75KXLXHNk=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    xsdata
     pydantic
+    xsdata
   ];
 
   nativeCheckInputs = [
@@ -37,19 +43,18 @@ buildPythonPackage rec {
     click-default-group
     docformatter
     jinja2
-    toposort
     pytestCheckHook
+    toposort
   ];
 
-  pythonImportsCheck = [
-    "xsdata_pydantic"
-  ];
+  pythonImportsCheck = [ "xsdata_pydantic" ];
 
   meta = {
-    description = "Naive XML & JSON Bindings for python pydantic classes!";
+    description = "Naive XML & JSON Bindings for python pydantic classes";
     homepage = "https://github.com/tefra/xsdata-pydantic";
+    changelog = "https://github.com/tefra/xsdata-pydantic/blob/${finalAttrs.src.tag}/CHANGES.md";
     maintainers = with lib.maintainers; [ berrij ];
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
-}
+})
