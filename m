From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.modal: 1.5.5 -> 1.6.2
Date: Thu, 08 Oct 2026 23:10:57 +0000
Message-ID: <571913.patch.f06ac623f0b5@nixpkgs.nixlore.dev>
In-Reply-To: <571913@nixpkgs.nixlore.dev>
References: <571913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571913/commits/f06ac623f0b5dd87a9e3d4b834f102f39493b3fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/modal-labs/modal-client/compare/py/v1.5.5...py/v1.6.2

Changelog: https://github.com/modal-labs/modal-client/blob/py/v1.6.2/py/CHANGELOG.md
---
 .../python-modules/modal/default.nix          | 87 +++++++++++--------
 1 file changed, 52 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
index e2d7fe04538a..a8ca65bf6c8b 100644
--- a/pkgs/development/python-modules/modal/default.nix
+++ b/pkgs/development/python-modules/modal/default.nix
@@ -1,22 +1,40 @@
 {
   lib,
-  aiohttp,
   buildPythonPackage,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
+  grpcio-tools,
+  grpclib,
+  installAgentSkills,
+  invoke,
+  ipython,
+  mypy-protobuf,
+  ruff,
+
+  # dependencies
+  aiohttp,
   cbor2,
   certifi,
   click,
+  protobuf,
+  rich,
+  synchronicity,
+  toml,
+  typer,
+  types-certifi,
+  types-toml,
+  typing-extensions,
+  watchfiles,
+
+  # tests
   fastapi,
   fetchFromGitHub,
   flaky,
-  grpcio-tools,
-  grpclib,
   httpx,
-  installAgentSkills,
-  invoke,
-  ipython,
   mypy,
-  mypy-protobuf,
-  protobuf,
   pyjwt,
   pytest-asyncio,
   pytest-env,
@@ -24,62 +42,61 @@
   pytest-timeout,
   pytestCheckHook,
   python-dotenv,
-  rich,
-  ruff,
-  setuptools,
   six,
-  synchronicity,
-  toml,
-  typer,
-  types-certifi,
-  types-toml,
-  typing-extensions,
-  watchfiles,
   versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "modal";
-  version = "1.5.5";
+  version = "1.6.2";
   pyproject = true;
-
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "modal-labs";
     repo = "modal-client";
     tag = "py/v${finalAttrs.version}";
-    hash = "sha256-KHk7NWfcp+xN2VHU/k6YLxJRKGUeJR5erXC7DBDgSYo=";
+    hash = "sha256-Tg1VvCKuDWuF67bfUtKadat2eVZAXru5g17aXLnwR8U=";
   };
   sourceRoot = "${finalAttrs.src.name}/py";
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail 'setuptools~=77.0.3' setuptools
-    patchShebangs protoc_plugin/plugin.py
-    inv protoc
-    inv type-stubs
-  '';
+  postPatch =
+    # On Python 3.14 (deferred annotations), `list` resolves to the classes' own `list` methods,
+    # which breaks `inv type-stubs`
+    ''
+      substituteInPlace modal/sandbox/_sandbox.py \
+        --replace-fail \
+          "import asyncio" \
+          "import asyncio, builtins" \
+        --replace-fail \
+          "-> list[tuple[str, str]]:" \
+          "-> builtins.list[tuple[str, str]]:"
+      substituteInPlace modal/_workspace.py \
+        --replace-fail \
+          "-> list[ServiceUserInfo]:" \
+          "-> builtins.list[ServiceUserInfo]:"
+    ''
+    + ''
+      patchShebangs protoc_plugin/plugin.py
+      inv protoc
+      inv type-stubs
+    '';
 
   build-system = [
     setuptools
   ];
 
   nativeBuildInputs = [
+    grpcio-tools
+    grpclib
     installAgentSkills
     invoke
     ipython
-    grpcio-tools
-    grpclib
-    synchronicity
     mypy-protobuf
     ruff
   ]
   ++ synchronicity.optional-dependencies.compile;
 
-  pythonRelaxDeps = [
-    "protobuf"
-  ];
-
   dependencies = [
     aiohttp
     cbor2
@@ -155,7 +172,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python client library for Modal (serverless compute provider)";
     homepage = "https://github.com/modal-labs/modal-client";
-    changelog = "https://github.com/modal-labs/modal-client/blob/${finalAttrs.src.tag}/py/CHANGELOG.md";
+    changelog = "https://github.com/modal-labs/modal-client/blob/${finalAttrs.src.rev}/py/CHANGELOG.md";
     mainProgram = "modal";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ Kharacternyk ];
