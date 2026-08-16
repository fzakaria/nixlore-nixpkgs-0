From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ipydatagrid: cleanup, fix
Date: Sun, 16 Aug 2026 21:18:59 +0000
Message-ID: <553444.patch.eddacd7a5ff7@nixpkgs.nixlore.dev>
In-Reply-To: <553444@nixpkgs.nixlore.dev>
References: <553444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553444/commits/eddacd7a5ff7bb7e6692361a32748537be33b02b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipydatagrid/default.nix    | 59 +++++++++++--------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/ipydatagrid/default.nix b/pkgs/development/python-modules/ipydatagrid/default.nix
index 2b4c21903783..909eb2ffb0f2 100644
--- a/pkgs/development/python-modules/ipydatagrid/default.nix
+++ b/pkgs/development/python-modules/ipydatagrid/default.nix
@@ -2,45 +2,59 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
 
+  # nativeBuildInputs
+  yarn-berry_3,
+
+  # build-system
   hatchling,
   hatch-jupyter-builder,
   jupyterlab,
+
+  # dependencies
   bqplot,
   ipywidgets,
   pandas,
   py2vega,
-  yarn-berry_3,
-}:
 
-let
-  yarn-berry = yarn-berry_3;
-in
+  # tests
+  pytestCheckHook,
+}:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ipydatagrid";
   version = "1.4.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jupyter-widgets";
     repo = "ipydatagrid";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-6jaIYgLbNXIYzM+mZIVMZ1CXOpcbVK5k9nzGjq5UdLI=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml package.json \
+      --replace-fail 'jlpm' 'yarn'
+  '';
+
+  yarnOfflineCache = yarn-berry_3.fetchYarnBerryDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-5KZl9mK6xNvy2XdWieH20hEZJ+h/KzvjOfpo78FlWpg=";
+  };
+
+  nativeBuildInputs = [
+    yarn-berry_3
+    yarn-berry_3.yarnBerryConfigHook
+  ];
+
   build-system = [
     hatchling
     hatch-jupyter-builder
     jupyterlab
   ];
 
-  nativeBuildInputs = [
-    yarn-berry.yarnBerryConfigHook
-    yarn-berry
-  ];
-
   dependencies = [
     bqplot
     ipywidgets
@@ -48,25 +62,22 @@ buildPythonPackage rec {
     py2vega
   ];
 
-  offlineCache = yarn-berry.fetchYarnBerryDeps {
-    inherit src;
-    hash = "sha256-5KZl9mK6xNvy2XdWieH20hEZJ+h/KzvjOfpo78FlWpg=";
-  };
-
-  preConfigure = ''
-    substituteInPlace pyproject.toml package.json \
-      --replace-fail 'jlpm' 'yarn'
-  '';
+  pythonImportsCheck = [ "ipydatagrid" ];
 
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Expects the pandas 2 table schema; pandas 3 tags string columns with `extDtype: "str"`
+    "test_data_object_generation"
+  ];
+
   meta = {
     description = "Fast Datagrid widget for the Jupyter Notebook and JupyterLab";
     homepage = "https://github.com/jupyter-widgets/ipydatagrid";
-    changelog = "https://github.com/jupyter-widgets/ipydatagrid/releases/tag/${version}";
+    changelog = "https://github.com/jupyter-widgets/ipydatagrid/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ flokli ];
   };
-}
+})
