From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-machine-learning: fix immich-model pname
Date: Mon, 12 Oct 2026 21:58:01 +0000
Message-ID: <573401.patch.ce6efcf6036a@nixpkgs.nixlore.dev>
In-Reply-To: <573401@nixpkgs.nixlore.dev>
References: <573401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573401/commits/ce6efcf6036ad77b315c0f68d210dbc3ae6a123e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../immich-machine-learning/immich-model.nix  | 50 +++++++++++++++++++
 .../immich-machine-learning/immich-models.nix | 50 -------------------
 .../im/immich-machine-learning/package.nix    |  4 +-
 3 files changed, 52 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/im/immich-machine-learning/immich-model.nix
 delete mode 100644 pkgs/by-name/im/immich-machine-learning/immich-models.nix

diff --git a/pkgs/by-name/im/immich-machine-learning/immich-model.nix b/pkgs/by-name/im/immich-machine-learning/immich-model.nix
new file mode 100644
index 000000000000..cb70ca60a579
--- /dev/null
+++ b/pkgs/by-name/im/immich-machine-learning/immich-model.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  immich,
+  buildPythonPackage,
+  # build-system
+  hatchling,
+  # dependencies
+  numpy,
+  onnx,
+  onnx-ir,
+  onnxscript,
+  safetensors,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "immich-model";
+  version = "0-unstable-2026-10-06";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "immich-app";
+    repo = "ml-models";
+    rev = "8bf3fd1b44b0c8608f52fb6e50ddff52826576d8";
+    hash = "sha256-HkgA6o3AM7evoMn86y+v/eGmQaPiE1nvnxWWgGIg4YQ=";
+  };
+
+  pythonRelaxDeps = [
+    "safetensors"
+  ];
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    numpy
+    onnx
+    onnx-ir
+    onnxscript
+    safetensors
+  ];
+
+  meta = {
+    description = "${immich.meta.description} (machine learning models)";
+    homepage = "https://github.com/immich-app/ml-models";
+    license = lib.licenses.agpl3Only;
+    inherit (immich.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/im/immich-machine-learning/immich-models.nix b/pkgs/by-name/im/immich-machine-learning/immich-models.nix
deleted file mode 100644
index 03f51e11619b..000000000000
--- a/pkgs/by-name/im/immich-machine-learning/immich-models.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  immich,
-  buildPythonPackage,
-  # build-system
-  hatchling,
-  # dependencies
-  numpy,
-  onnx,
-  onnx-ir,
-  onnxscript,
-  safetensors,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "immich-models";
-  version = "0-unstable-2026-10-06";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "immich-app";
-    repo = "ml-models";
-    rev = "8bf3fd1b44b0c8608f52fb6e50ddff52826576d8";
-    hash = "sha256-HkgA6o3AM7evoMn86y+v/eGmQaPiE1nvnxWWgGIg4YQ=";
-  };
-
-  pythonRelaxDeps = [
-    "safetensors"
-  ];
-
-  build-system = [
-    hatchling
-  ];
-
-  dependencies = [
-    numpy
-    onnx
-    onnx-ir
-    onnxscript
-    safetensors
-  ];
-
-  meta = {
-    description = "${immich.meta.description} (machine learning models)";
-    homepage = "https://github.com/immich-app/ml-models";
-    license = lib.licenses.agpl3Only;
-    inherit (immich.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 488bf648d6ea..2536cd3d6455 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -46,7 +46,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       uvicorn
       rapidocr
 
-      finalAttrs.passthru.immich-models
+      finalAttrs.passthru.immich-model
     ]
     ++ uvicorn.optional-dependencies.standard;
 
@@ -85,7 +85,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     tests = {
       inherit (nixosTests) immich;
     };
-    immich-models = python.pkgs.callPackage ./immich-models.nix { };
+    immich-model = python.pkgs.callPackage ./immich-model.nix { };
   };
 
   meta = {
