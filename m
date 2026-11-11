From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Wed, 11 Nov 2026 17:48:59 +0000
Message-ID: <586824.patch.965a2727151b@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/965a2727151bbde206b51d33fe8b29bda366d4e3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../datalab-platform/default.nix              | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index eaf67595def1..17c4b0bf7553 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -11,11 +11,14 @@
   setuptools,
 
   # dependencies
+  datalab-capsule,
   fastapi,
   guidata,
+  jedi,
   numpy,
   packaging,
   pandas,
+  pip,
   plotpy,
   psutil,
   pydantic,
@@ -23,6 +26,7 @@
   scikit-image,
   scipy,
   sigima,
+  sigimax,
   uvicorn,
 
   # optional-dependencies
@@ -40,6 +44,7 @@
   sphinx-intl,
   sphinx-sitemap,
   sphinxcontrib-svg2pdfconverter,
+  sphinxext-opengraph,
   opencv-python-headless,
   pyinstaller,
   pyqt5,
@@ -49,6 +54,7 @@
   pytest,
   pytest-xvfb,
   pytestCheckHook,
+  pyyaml,
   versionCheckHook,
   websockets,
 
@@ -58,14 +64,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalab-platform";
-  version = "1.2.2";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataLab-Platform";
     repo = "DataLab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c9ze/Qw6FZ78JEkoQzJSESf/0tWvbL9wHuE2xlzKlv8=";
+    hash = "sha256-hbGXTjuSScPgC/nIocIqJWiO5w7DEjCGwh0+iNZTWk0=";
   };
 
   # NOTE: DataLab is compatible with qt6, but it's apparently not perfect as
@@ -87,11 +93,18 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    datalab-capsule
     fastapi
     guidata
+    jedi
     numpy
     packaging
     pandas
+    # pip is used only in an isolated child processes with `--isolated --no-index --target`
+    # to install pinned plugin wheels into a profile (`~/.config/.DataLab_v1/installed_plugins/`)
+    # leaving the nix store, and global pip directory untouched.
+    # Without this the plugin's functionality is diminished
+    pip
     plotpy
     psutil
     pydantic
@@ -99,6 +112,7 @@ buildPythonPackage (finalAttrs: {
     scikit-image
     scipy
     sigima
+    sigimax
     uvicorn
   ]
   ++ uvicorn.optional-dependencies.standard
@@ -128,6 +142,7 @@ buildPythonPackage (finalAttrs: {
       sphinx-intl
       sphinx-sitemap
       sphinxcontrib-svg2pdfconverter
+      sphinxext-opengraph
     ];
     exe = [
       opencv-python-headless
@@ -142,13 +157,6 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  pythonRelaxDeps = [
-    "guidata"
-    "numpy"
-    "plotpy"
-    "scipy"
-  ];
-
   pythonImportsCheck = [
     "datalab"
   ];
@@ -161,6 +169,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     httpx2
     pytestCheckHook
+    pyyaml
   ]
   ++ lib.optionals fullTestSuite [
     pytest-xvfb
