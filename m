From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.qcodes: 0.53.0 -> 0.54.4
Date: Mon, 19 Jan 2026 08:58:42 +0000
Message-ID: <481579.patch.3e3c8389bb55@nixpkgs.nixlore.dev>
In-Reply-To: <481579@nixpkgs.nixlore.dev>
References: <481579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481579/commits/3e3c8389bb55e6f6a340d28b2aa1a738684fd5a1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/Qcodes/compare/v0.53.0...v0.54.4

Changelog: https://github.com/QCoDeS/Qcodes/releases/tag/v0.54.4
---
 .../python-modules/qcodes/default.nix         | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index 337f078f8855..33a7e8547639 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -14,11 +14,11 @@
   h5netcdf,
   h5py,
   ipykernel,
-  ipython,
   ipywidgets,
   jsonschema,
   libcst,
   matplotlib,
+  networkx,
   numpy,
   opentelemetry-api,
   packaging,
@@ -32,12 +32,10 @@
   typing-extensions,
   uncertainties,
   websockets,
-  wrapt,
   xarray,
 
   # optional-dependencies
   furo,
-  jinja2,
   nbsphinx,
   pyvisa-sim,
   scipy,
@@ -59,21 +57,23 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qcodes";
-  version = "0.53.0";
+  version = "0.54.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "Qcodes";
-    tag = "v${version}";
-    hash = "sha256-uXVL25U7szJF/v7OEsB9Ww1h6ziBxsMJdqhZG5qn0VU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xiD/Iy/5FVadOc9/AxUbGgpOlyli2g6/hwpY1J3/urE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'default-version = "0.0"' 'default-version = "${version}"'
+      --replace-fail \
+        'default-version = "0.54.0dev+Unknown"' \
+        'default-version = "${finalAttrs.version}"'
   '';
 
   build-system = [
@@ -88,10 +88,10 @@ buildPythonPackage rec {
     h5netcdf
     h5py
     ipykernel
-    ipython
     ipywidgets
     jsonschema
     matplotlib
+    networkx
     numpy
     opentelemetry-api
     packaging
@@ -105,7 +105,6 @@ buildPythonPackage rec {
     typing-extensions
     uncertainties
     websockets
-    wrapt
     xarray
   ];
 
@@ -113,7 +112,6 @@ buildPythonPackage rec {
     docs = [
       # autodocsumm
       furo
-      jinja2
       nbsphinx
       pyvisa-sim
       # qcodes-loop
@@ -160,6 +158,13 @@ buildPythonPackage rec {
     "--hypothesis-profile ci"
     # Follow upstream with settings
     "--durations=20"
+
+    # ERROR tests/test_interactive_widget.py - DeprecationWarning: Jupyter is migrating its paths to use standard platformdirs
+    # given by the platformdirs library.  To remove this warning and
+    # see the appropriate new directories, set the environment variable
+    # `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
+    # The use of platformdirs will be the default in `jupyter_core` v6
+    "-Wignore::DeprecationWarning"
   ];
 
   disabledTestPaths = [
@@ -200,10 +205,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python-based data acquisition framework";
-    changelog = "https://github.com/QCoDeS/Qcodes/releases/tag/${src.tag}";
+    changelog = "https://github.com/QCoDeS/Qcodes/releases/tag/${finalAttrs.src.tag}";
     downloadPage = "https://github.com/QCoDeS/Qcodes";
     homepage = "https://qcodes.github.io/Qcodes/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ evilmav ];
   };
-}
+})
