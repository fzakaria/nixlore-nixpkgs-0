From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-ml: rename from immich-machine-learning
Date: Fri, 13 Nov 2026 22:16:44 +0000
Message-ID: <587862.patch.bd9bb52810bf@nixpkgs.nixlore.dev>
In-Reply-To: <587862@nixpkgs.nixlore.dev>
References: <587862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587862/commits/bd9bb52810bf4aa6a9b06afd0d874d760384156c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what the project is called in pyproject.toml.
---
 .../immich-machine-learning/immich-model.nix  |  49 --------
 .../im/immich-machine-learning/package.nix    | 111 ------------------
 pkgs/by-name/im/immich-ml/immich-model.nix    |  49 ++++++++
 pkgs/by-name/im/immich-ml/package.nix         | 111 ++++++++++++++++++
 pkgs/by-name/im/immich/package.nix            |   4 +-
 .../rocm-modules/release-attrPaths.json       |   2 +-
 pkgs/top-level/aliases.nix                    |   1 +
 7 files changed, 164 insertions(+), 163 deletions(-)
 delete mode 100644 pkgs/by-name/im/immich-machine-learning/immich-model.nix
 delete mode 100644 pkgs/by-name/im/immich-machine-learning/package.nix
 create mode 100644 pkgs/by-name/im/immich-ml/immich-model.nix
 create mode 100644 pkgs/by-name/im/immich-ml/package.nix

diff --git a/pkgs/by-name/im/immich-machine-learning/immich-model.nix b/pkgs/by-name/im/immich-machine-learning/immich-model.nix
deleted file mode 100644
index 9cd2e6f0a14f..000000000000
--- a/pkgs/by-name/im/immich-machine-learning/immich-model.nix
+++ /dev/null
@@ -1,49 +0,0 @@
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
-  pname = "immich-model";
-  version = "0-unstable-2026-10-20";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "immich-app";
-    repo = "ml-models";
-    rev = "a1eeff2c2118d76067efecf4cc4630998eac519a";
-    hash = "sha256-q6J+QxyqQACkjoqEQk4YoKR0eP8vSzkihu5R+5oTXE0=";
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
deleted file mode 100644
index fcec837492b6..000000000000
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  immich,
-  ocl-icd,
-  openvino,
-  python3,
-  nixosTests,
-  stdenv,
-  yq,
-}:
-let
-  python = python3.override {
-    self = python;
-  };
-in
-python.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "immich-machine-learning";
-  inherit (immich) version;
-  src = "${immich.src}/machine-learning";
-  pyproject = true;
-
-  postPatch = ''
-    substituteInPlace immich_ml/sessions/ort.py \
-      --replace-fail 'Path(ort.__file__).parent / "capi" / "libopenvino_c.so"' '"${lib.getLib openvino}/lib/libopenvino_c.so"' \
-      --replace-fail '"libOpenCL.so.1"' '"${lib.getLib ocl-icd}/lib/libOpenCL.so.1"'
-
-    immich_model_rev=$(tomlq -r '.tool.uv.sources."immich-model".rev' pyproject.toml)
-    test $immich_model_rev = ${finalAttrs.passthru.immich-model.src.rev} \
-      || (echo "error: immich-model needs to updated to rev $immich_model_rev" && exit 1)
-  '';
-
-  nativeBuildInputs = [
-    yq
-  ];
-
-  pythonRelaxDeps = [
-    "huggingface-hub"
-  ];
-
-  build-system = with python.pkgs; [
-    hatchling
-  ];
-
-  dependencies =
-    with python.pkgs;
-    [
-      fastapi
-      gunicorn
-      huggingface-hub
-      numpy
-      onnx
-      opencv-python-headless
-      orjson
-      pillow
-      pillow-jxl-plugin
-      pydantic
-      pydantic-settings
-      python-multipart
-      rich
-      tokenizers
-      uvicorn
-      rapidocr
-
-      finalAttrs.passthru.immich-model
-    ]
-    ++ uvicorn.optional-dependencies.standard;
-
-  # aarch64-linux tries to get cpu information from /sys, which isn't available
-  # inside the nix build sandbox.
-  doCheck = stdenv.buildPlatform.system != "aarch64-linux";
-
-  nativeCheckInputs = with python.pkgs; [
-    httpx
-    pytest-asyncio
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  postInstall = ''
-    cp -r ann $out/${python.sitePackages}/
-
-    makeWrapper ${lib.getExe python.pkgs.gunicorn} "''${!outputBin}"/bin/machine-learning \
-      --prefix PYTHONPATH : "$out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}" \
-      --set-default MACHINE_LEARNING_WORKERS 1 \
-      --set-default MACHINE_LEARNING_WORKER_TIMEOUT 120 \
-      --set-default MACHINE_LEARNING_CACHE_FOLDER /var/cache/immich \
-      --set-default IMMICH_HOST "[::]" \
-      --set-default IMMICH_PORT 3003 \
-      --add-flags "immich_ml.main:app -k immich_ml.config.CustomUvicornWorker \
-        -w \"\$MACHINE_LEARNING_WORKERS\" \
-        -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
-        -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\""
-  '';
-
-  passthru = {
-    # version and src come from immich, whose updateScript updates both
-    updateScript = null;
-
-    tests = {
-      inherit (nixosTests) immich;
-    };
-    immich-model = python.pkgs.callPackage ./immich-model.nix { };
-  };
-
-  meta = {
-    description = "${immich.meta.description} (machine learning component)";
-    homepage = "https://github.com/immich-app/immich/tree/main/machine-learning";
-    mainProgram = "machine-learning";
-    inherit (immich.meta) license maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/im/immich-ml/immich-model.nix b/pkgs/by-name/im/immich-ml/immich-model.nix
new file mode 100644
index 000000000000..9cd2e6f0a14f
--- /dev/null
+++ b/pkgs/by-name/im/immich-ml/immich-model.nix
@@ -0,0 +1,49 @@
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
+  version = "0-unstable-2026-10-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "immich-app";
+    repo = "ml-models";
+    rev = "a1eeff2c2118d76067efecf4cc4630998eac519a";
+    hash = "sha256-q6J+QxyqQACkjoqEQk4YoKR0eP8vSzkihu5R+5oTXE0=";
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
diff --git a/pkgs/by-name/im/immich-ml/package.nix b/pkgs/by-name/im/immich-ml/package.nix
new file mode 100644
index 000000000000..136a78c43d56
--- /dev/null
+++ b/pkgs/by-name/im/immich-ml/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  immich,
+  ocl-icd,
+  openvino,
+  python3,
+  nixosTests,
+  stdenv,
+  yq,
+}:
+let
+  python = python3.override {
+    self = python;
+  };
+in
+python.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "immich-ml";
+  inherit (immich) version;
+  src = "${immich.src}/machine-learning";
+  pyproject = true;
+
+  postPatch = ''
+    substituteInPlace immich_ml/sessions/ort.py \
+      --replace-fail 'Path(ort.__file__).parent / "capi" / "libopenvino_c.so"' '"${lib.getLib openvino}/lib/libopenvino_c.so"' \
+      --replace-fail '"libOpenCL.so.1"' '"${lib.getLib ocl-icd}/lib/libOpenCL.so.1"'
+
+    immich_model_rev=$(tomlq -r '.tool.uv.sources."immich-model".rev' pyproject.toml)
+    test $immich_model_rev = ${finalAttrs.passthru.immich-model.src.rev} \
+      || (echo "error: immich-model needs to updated to rev $immich_model_rev" && exit 1)
+  '';
+
+  nativeBuildInputs = [
+    yq
+  ];
+
+  pythonRelaxDeps = [
+    "huggingface-hub"
+  ];
+
+  build-system = with python.pkgs; [
+    hatchling
+  ];
+
+  dependencies =
+    with python.pkgs;
+    [
+      fastapi
+      gunicorn
+      huggingface-hub
+      numpy
+      onnx
+      opencv-python-headless
+      orjson
+      pillow
+      pillow-jxl-plugin
+      pydantic
+      pydantic-settings
+      python-multipart
+      rich
+      tokenizers
+      uvicorn
+      rapidocr
+
+      finalAttrs.passthru.immich-model
+    ]
+    ++ uvicorn.optional-dependencies.standard;
+
+  # aarch64-linux tries to get cpu information from /sys, which isn't available
+  # inside the nix build sandbox.
+  doCheck = stdenv.buildPlatform.system != "aarch64-linux";
+
+  nativeCheckInputs = with python.pkgs; [
+    httpx
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  postInstall = ''
+    cp -r ann $out/${python.sitePackages}/
+
+    makeWrapper ${lib.getExe python.pkgs.gunicorn} "''${!outputBin}"/bin/machine-learning \
+      --prefix PYTHONPATH : "$out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}" \
+      --set-default MACHINE_LEARNING_WORKERS 1 \
+      --set-default MACHINE_LEARNING_WORKER_TIMEOUT 120 \
+      --set-default MACHINE_LEARNING_CACHE_FOLDER /var/cache/immich \
+      --set-default IMMICH_HOST "[::]" \
+      --set-default IMMICH_PORT 3003 \
+      --add-flags "immich_ml.main:app -k immich_ml.config.CustomUvicornWorker \
+        -w \"\$MACHINE_LEARNING_WORKERS\" \
+        -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
+        -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\""
+  '';
+
+  passthru = {
+    # version and src come from immich, whose updateScript updates both
+    updateScript = null;
+
+    tests = {
+      inherit (nixosTests) immich;
+    };
+    immich-model = python.pkgs.callPackage ./immich-model.nix { };
+  };
+
+  meta = {
+    description = "${immich.meta.description} (machine learning component)";
+    homepage = "https://github.com/immich-app/immich/tree/main/machine-learning";
+    mainProgram = "machine-learning";
+    inherit (immich.meta) license maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 75884696a743..4dd8995bd3b1 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -11,7 +11,7 @@
   runCommand,
   nix-update-script,
   nixosTests,
-  immich-machine-learning,
+  immich-ml,
   # build-time deps
   pkg-config,
   makeWrapper,
@@ -240,7 +240,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (nixosTests) immich immich-vectorchord-reindex;
     };
 
-    machine-learning = immich-machine-learning.override {
+    machine-learning = immich-ml.override {
       immich = finalAttrs.finalPackage;
     };
 
diff --git a/pkgs/development/rocm-modules/release-attrPaths.json b/pkgs/development/rocm-modules/release-attrPaths.json
index a11324d54c3d..fa520fb7bb39 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -98,7 +98,7 @@
     "icm",
     "ieda",
     "imagination",
-    "immich-machine-learning",
+    "immich-ml",
     "intel-llvm",
     "ior",
     "itk",
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d83fdb1c82ff..85124cdce0ac 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1279,6 +1279,7 @@ mapAliases {
   imaginer = throw "'imaginer' has been removed due to lack of upstream maintenance"; # Added 2025-08-15
   imapnotify = throw "'imapnotify' has been removed because it is unmaintained upstream"; # Added 2025-11-14
   immersed-vr = throw "'immersed-vr' has been renamed to/replaced by 'immersed'"; # Converted to throw 2025-10-27
+  immich-machine-learning = immich-ml; # added 2026-11-13
   inconsolata-nerdfont = throw "'inconsolata-nerdfont' has been renamed to/replaced by 'nerd-fonts.inconsolata'"; # Converted to throw 2025-10-27
   incrtcl = throw "'incrtcl' has been renamed to/replaced by 'tclPackages.incrtcl'"; # Converted to throw 2025-10-27
   indicator-application-gtk2 = throw "'indicator-application-gtk2' has been removed as it depended on the deprecated GTK 2 engine. Consider using 'indicator-application-gtk3' instead."; # Added 2026-08-10
