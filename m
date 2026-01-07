From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio: clean up dependencies
Date: Wed, 07 Jan 2026 15:37:42 +0000
Message-ID: <477777.patch.40e1fd425865@nixpkgs.nixlore.dev>
In-Reply-To: <477777@nixpkgs.nixlore.dev>
References: <477777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477777/commits/40e1fd425865e88ed94ef0306955a5add7508207
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradio/default.nix         | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index b0d26e52a3bd..10e718f502f9 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   writeScript,
   writeShellScriptBin,
   gradio,
@@ -20,37 +21,34 @@
   pnpmConfigHook,
 
   # dependencies
-  setuptools,
   aiofiles,
   anyio,
+  audioop-lts,
   brotli,
-  diffusers,
   fastapi,
   ffmpy,
   gradio-client,
   groovy,
   httpx,
   huggingface-hub,
-  importlib-resources,
   jinja2,
   markupsafe,
-  matplotlib,
   numpy,
   orjson,
   packaging,
   pandas,
   pillow,
-  polars,
   pydantic,
   python-multipart,
   pydub,
   pyyaml,
   safehttpx,
   semantic-version,
+  starlette,
+  tomlkit,
+  typer,
   typing-extensions,
   uvicorn,
-  typer,
-  tomlkit,
 
   # oauth
   authlib,
@@ -61,11 +59,13 @@
   hypothesis,
   altair,
   boto3,
+  diffusers,
   docker,
   gradio-pdf,
   ffmpeg,
   ipython,
   mcp,
+  polars,
   pytest-asyncio,
   respx,
   scikit-image,
@@ -129,37 +129,36 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    setuptools # needed for 'pkg_resources'
     aiofiles
     anyio
     brotli
-    diffusers
     fastapi
     ffmpy
     gradio-client
     groovy
     httpx
     huggingface-hub
-    importlib-resources
     jinja2
     markupsafe
-    matplotlib
     numpy
     orjson
     packaging
     pandas
     pillow
-    polars
     pydantic
     python-multipart
     pydub
     pyyaml
     safehttpx
     semantic-version
+    starlette
+    tomlkit
+    typer
     typing-extensions
     uvicorn
-    typer
-    tomlkit
+  ]
+  ++ lib.optionals (pythonAtLeast "3.13") [
+    audioop-lts
   ];
 
   optional-dependencies.oauth = [
@@ -171,12 +170,14 @@ buildPythonPackage rec {
     altair
     boto3
     brotli
+    diffusers
     docker
     ffmpeg
     gradio-pdf
     hypothesis
     ipython
     mcp
+    polars
     pytest-asyncio
     pytestCheckHook
     respx
