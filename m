From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.euporie: 2.10.3 -> 2.10.4
Date: Sun, 01 Mar 2026 17:23:13 +0000
Message-ID: <495559.patch.55439be74735@nixpkgs.nixlore.dev>
In-Reply-To: <495559@nixpkgs.nixlore.dev>
References: <495559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495559/commits/55439be7473519a6af4afd8e0471fc9f97539c1f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joouha/euporie/compare/v2.10.3...v2.10.4
---
 .../python-modules/euporie/default.nix        | 100 ++++++++++--------
 1 file changed, 53 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/euporie/default.nix b/pkgs/development/python-modules/euporie/default.nix
index 69eb019afc98..feabf817bf00 100644
--- a/pkgs/development/python-modules/euporie/default.nix
+++ b/pkgs/development/python-modules/euporie/default.nix
@@ -2,96 +2,100 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+
+  # build-system
   hatchling,
+  setuptools,
+
+  # dependencies
   aenum,
   aiohttp,
-  prompt-toolkit,
-  pygments,
-  nbformat,
-  jupyter-client,
-  typing-extensions,
   fastjsonschema,
-  platformdirs,
-  pyperclip,
+  flatlatex,
+  fsspec,
   imagesize,
-  markdown-it-py,
+  ipykernel,
+  jupyter-client,
+  jupytext,
   linkify-it-py,
+  markdown-it-py,
   mdit-py-plugins,
-  flatlatex,
-  timg,
+  nbformat,
   pillow,
+  platformdirs,
+  prompt-toolkit,
+  pygments,
+  pyperclip,
+  python-code-minimap,
   sixelcrop,
+  timg,
+  typing-extensions,
   universal-pathlib,
-  fsspec,
-  jupytext,
-  ipykernel,
-  pytestCheckHook,
+
+  # tests
+  html2text,
   pytest-asyncio,
   pytest-cov-stub,
+  pytestCheckHook,
   python-magic,
-  html2text,
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "euporie";
-  version = "2.10.3";
+  version = "2.10.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joouha";
     repo = "euporie";
-    tag = "v${version}";
-    hash = "sha256-wXHhv5vK17XDGh+2GTaw7hoSi4tC9jGVoyrfw1yt6Zo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JzCVpI1O+KM+V4fLw+vwAsFbUK5SXZvAZWffzojU0u0=";
   };
 
   build-system = [
-    setuptools
     hatchling
+    setuptools
   ];
 
+  pythonRelaxDeps = [
+    "markdown-it-py"
+    "mdit-py-plugins"
+    "platformdirs"
+    "universal-pathlib"
+  ];
   dependencies = [
     aenum
     aiohttp
-    prompt-toolkit
-    pygments
-    nbformat
-    jupyter-client
-    typing-extensions
     fastjsonschema
-    platformdirs
-    pyperclip
+    flatlatex
+    fsspec
     imagesize
-    markdown-it-py
+    ipykernel
+    jupyter-client
+    jupytext
     linkify-it-py
+    markdown-it-py
     mdit-py-plugins
-    flatlatex
-    timg
+    nbformat
     pillow
+    platformdirs
+    prompt-toolkit
+    pygments
+    pyperclip
+    python-code-minimap
     sixelcrop
+    timg
+    typing-extensions
     universal-pathlib
-    fsspec
-    jupytext
-    ipykernel
   ];
 
-  pythonRelaxDeps = [
-    "aenum"
-    "linkify-it-py"
-    "markdown-it-py"
-    "mdit-py-plugins"
-    "platformdirs"
-  ];
-
-  doCheck = true;
-
   nativeCheckInputs = [
-    pytestCheckHook
+    html2text
     pytest-asyncio
     pytest-cov-stub
+    pytestCheckHook
     python-magic
-    html2text
     writableTmpDirAsHomeHook
   ];
 
@@ -106,6 +110,8 @@ buildPythonPackage rec {
       ```
     '';
     homepage = "https://euporie.readthedocs.io/";
+    downloadPage = "https://github.com/joouha/euporie";
+    changelog = "https://github.com/joouha/euporie/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     mainProgram = "euporie";
     maintainers = with lib.maintainers; [
@@ -113,4 +119,4 @@ buildPythonPackage rec {
       renesat
     ];
   };
-}
+})
