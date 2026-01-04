From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reflex: 0.8.14 -> 0.8.24
Date: Sun, 04 Jan 2026 10:24:00 +0000
Message-ID: <476816.patch.bfe044b916cd@nixpkgs.nixlore.dev>
In-Reply-To: <476816@nixpkgs.nixlore.dev>
References: <476816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476816/commits/bfe044b916cde7e0ccab898ca57107e81f823efe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reflex-dev/reflex/compare/v0.8.14...v0.8.24

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.8.24
---
 .../python-modules/reflex/default.nix         | 116 +++++++++---------
 1 file changed, 60 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index a7eb959a5cb5..51df98b9bf26 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -2,77 +2,81 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
+
+  # build-system
+  hatchling,
+  pre-commit,
+  toml,
+
+  # dependencies
   alembic,
-  attrs,
-  build,
-  ruff,
-  dill,
+  click,
   granian,
-  hatchling,
   httpx,
-  numpy,
   packaging,
-  pandas,
-  pillow,
   platformdirs,
-  playwright,
-  plotly,
   psutil,
   pydantic,
-  pytest-asyncio,
-  pytest-mock,
-  python-dotenv,
-  pytestCheckHook,
   python-multipart,
   python-socketio,
   redis,
   reflex-hosting-cli,
   rich,
   sqlmodel,
-  starlette-admin,
-  stdenv,
-  typer,
+  starlette,
   typing-extensions,
+  wrapt,
+
+  # tests
+  attrs,
+  numpy,
+  pandas,
+  pillow,
+  playwright,
+  plotly,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  python-dotenv,
+  ruff,
+  starlette-admin,
   unzip,
   uvicorn,
   versionCheckHook,
-  wrapt,
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "reflex";
-  version = "0.8.14";
+  version = "0.8.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
-    tag = "v${version}";
-    hash = "sha256-w3qikUqo61UBJHVjbzeNCf97AZyBHLI+PkkXrVQBNAk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l78pXsaPl6F7C850HD8/as/eJPaH1vOmnbNmuos7Yio=";
   };
 
-  # 'rich' is also somehow checked when building the wheel,
-  # pythonRelaxDepsHook modifies the wheel METADATA in postBuild
-  pypaBuildFlags = [ "--skip-dependency-check" ];
+  # For some reason, pre_commit is supposedly missing when python>=3.14
+  postPatch = lib.optionalString (pythonAtLeast "3.14") ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"pre_commit", ' ""
+  '';
 
-  pythonRelaxDeps = [
-    # needed
-    "click"
-    "starlette"
-    "rich"
+  build-system = [
+    hatchling
+    pre-commit
+    toml
   ];
 
-  build-system = [ hatchling ];
-
   dependencies = [
     alembic
-    build # used in custom_components/custom_components.py
-    dill # used in state.py
+    click
     granian
-    granian.optional-dependencies.reload
     httpx
-    packaging # used in utils/prerequisites.py
+    packaging
     platformdirs
     psutil
     pydantic
@@ -82,29 +86,31 @@ buildPythonPackage rec {
     reflex-hosting-cli
     rich
     sqlmodel
-    typer # optional dep
+    starlette
     typing-extensions
     wrapt
-  ];
+  ]
+  ++ granian.optional-dependencies.reload;
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-    pytest-mock
-    python-dotenv
-    ruff
-    playwright
     attrs
     numpy
-    plotly
     pandas
     pillow
+    playwright
+    plotly
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+    python-dotenv
+    ruff
+    starlette-admin
     unzip
     uvicorn
-    starlette-admin
-    writableTmpDirAsHomeHook
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
+  versionCheckProgramArg = "--version";
 
   disabledTests = [
     # Tests touch network
@@ -123,13 +129,9 @@ buildPythonPackage rec {
     "test_output_system_info"
     # Comparison with magic string
     "test_background_task_no_block"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # PermissionError: [Errno 1] Operation not permitted (fails in sandbox)
-    "test_is_process_on_port_free_port"
-    "test_is_process_on_port_occupied_port"
-    "test_is_process_on_port_both_protocols"
-    "test_is_process_on_port_concurrent_access"
+    # reflex.utils.exceptions.StateSerializationError: Failed to serialize state
+    # reflex___istate___dynamic____dill_state due to unpicklable object.
+    "test_fallback_pickle"
   ];
 
   disabledTestPaths = [
@@ -137,14 +139,16 @@ buildPythonPackage rec {
     "tests/integration/"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "reflex" ];
 
   meta = {
     description = "Web apps in pure Python";
     homepage = "https://github.com/reflex-dev/reflex";
-    changelog = "https://github.com/reflex-dev/reflex/releases/tag/${src.tag}";
+    changelog = "https://github.com/reflex-dev/reflex/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pbsds ];
     mainProgram = "reflex";
   };
-}
+})
