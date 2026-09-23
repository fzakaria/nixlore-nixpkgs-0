From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.labelbox: modernize
Date: Wed, 23 Sep 2026 12:22:49 +0000
Message-ID: <566172.patch.290c5fa838a1@nixpkgs.nixlore.dev>
In-Reply-To: <566172@nixpkgs.nixlore.dev>
References: <566172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566172/commits/290c5fa838a1479023722e2ca782080f695f5479
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/labelbox/default.nix       | 49 ++++---------------
 1 file changed, 9 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index f564adf76c6b..28d333a20bec 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -6,7 +6,7 @@
   google-api-core,
   hatchling,
   imagesize,
-  mypy,
+  lbox-clients,
   nbconvert,
   nbformat,
   numpy,
@@ -29,50 +29,22 @@
   typing-extensions,
 }:
 
-let
+buildPythonPackage (finalAttrs: {
+  pname = "labelbox";
   version = "7.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Labelbox";
     repo = "labelbox-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6NTrac0C1rFFVk2+/Nt82p9VH1WxwYMkgVP2uqn+j2k=";
   };
 
-  lbox-clients = buildPythonPackage {
-    inherit src version pyproject;
-
-    pname = "lbox-clients";
-
-    sourceRoot = "${src.name}/libs/lbox-clients";
-
-    build-system = [ hatchling ];
-
-    dependencies = [
-      google-api-core
-      requests
-    ];
-
-    nativeCheckInputs = [
-      pytestCheckHook
-      pytest-cov-stub
-    ];
-
-    doCheck = true;
-
-    __darwinAllowLocalNetworking = true;
-  };
-in
-buildPythonPackage rec {
-  inherit src version pyproject;
-
-  pname = "labelbox";
-
-  sourceRoot = "${src.name}/libs/labelbox";
+  sourceRoot = "${finalAttrs.src.name}/libs/labelbox";
 
   pythonRelaxDeps = [
-    "mypy"
+    "lbox-clients"
     "python-dateutil"
   ];
 
@@ -87,7 +59,6 @@ buildPythonPackage rec {
     strenum
     tqdm
     geojson
-    mypy
     pyyaml
   ];
 
@@ -114,7 +85,7 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
   ]
-  ++ optional-dependencies.data;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   disabledTestPaths = [
     # Requires network access
@@ -124,8 +95,6 @@ buildPythonPackage rec {
     "tests/unit/test_label_data_type.py"
   ];
 
-  doCheck = true;
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "labelbox" ];
@@ -133,8 +102,8 @@ buildPythonPackage rec {
   meta = {
     description = "Platform API for LabelBox";
     homepage = "https://github.com/Labelbox/labelbox-python";
-    changelog = "https://github.com/Labelbox/labelbox-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/Labelbox/labelbox-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rakesh4g ];
   };
-}
+})
