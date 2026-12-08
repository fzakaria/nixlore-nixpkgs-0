From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hvplot: 0.12.2 -> 0.13.0
Date: Tue, 08 Dec 2026 14:43:06 +0000
Message-ID: <599363.patch.62c9f336af1b@nixpkgs.nixlore.dev>
In-Reply-To: <599363@nixpkgs.nixlore.dev>
References: <599363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599363/commits/62c9f336af1b0df38a4ded1e418dea802ee73055
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hvplot/default.nix         | 44 +++++++++++++------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/hvplot/default.nix b/pkgs/development/python-modules/hvplot/default.nix
index da95dc44a9a6..a22d335f405b 100644
--- a/pkgs/development/python-modules/hvplot/default.nix
+++ b/pkgs/development/python-modules/hvplot/default.nix
@@ -8,33 +8,41 @@
   hatchling,
 
   # dependencies
+  packaging,
+  panel,
+  param,
   bokeh,
   colorcet,
   holoviews,
   pandas,
+  numpy,
 
   # tests
-  pytestCheckHook,
-  dask,
-  xarray,
   bokeh-sampledata,
-  parameterized,
-  selenium,
+  dask,
   matplotlib,
-  scipy,
+  parameterized,
   plotly,
+  pyarrow,
+  pytest-randomly,
+  pytest-socket,
+  pytest-xdist,
+  pytestCheckHook,
+  scipy,
+  selenium,
+  xarray,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "hvplot";
-  version = "0.12.2";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holoviz";
     repo = "hvplot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hJ9lgpM3AVyDeFxobUKDNYO39NKEejSDywOgnHPEm2c=";
+    hash = "sha256-JPGkSVQBXnzGeCqVmwad2M1qYoSLaLZOwX3fk0ZI/4A=";
   };
 
   build-system = [
@@ -46,19 +54,27 @@ buildPythonPackage (finalAttrs: {
     bokeh
     colorcet
     holoviews
+    numpy
+    packaging
     pandas
+    panel
+    param
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    dask
-    xarray
     bokeh-sampledata
-    parameterized
-    selenium
+    dask
     matplotlib
-    scipy
+    parameterized
     plotly
+    pyarrow
+    pytest-randomly
+    pytest-socket
+    pytest-xdist
+    pytestCheckHook
+    scipy
+    selenium
+    xarray
   ];
 
   disabledTests = [
