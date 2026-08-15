From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm-metal: init at 0.3.0-unstable-2026-08-24
Date: Sat, 15 Aug 2026 21:40:37 +0000
Message-ID: <553128.patch.88cf169722b5@nixpkgs.nixlore.dev>
In-Reply-To: <553128@nixpkgs.nixlore.dev>
References: <553128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553128/commits/88cf169722b53067a59b11ddad4758e65182d057
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add metal-toolchain derivation (requireFile-based Xcode Metal toolchain)
- Add metal-cpp multi-version package matching Xcode releases
- Add config.metalSupport option to nixpkgs config (like cudaSupport/rocmSupport)
- Add metalSupport parameter to mlx, mlx-lm, mlx-vlm, and vllm for config-based
  gating of Metal builds, import checks, and tests (Metal device unavailable
  in sandbox)
- Add vllm-metal plugin derivation with from-source C++/Metal shader build
  and update script for versioning
- vllm depends on vllm-metal when metalSupport

Assisted-by: OpenCode (GLM 5.2)
---
 .../python-modules/mlx-lm/default.nix         |   6 +-
 .../python-modules/mlx-vlm/default.nix        |   6 +-
 .../python-modules/mlx/default.nix            |  52 +++--
 .../python-modules/vllm-metal/Cargo.lock      | 180 ++++++++++++++++++
 .../python-modules/vllm-metal/default.nix     | 122 ++++++++++++
 .../python-modules/vllm-metal/update.sh       |  37 ++++
 .../vllm/0007-darwin-empty-target.patch       |  13 ++
 .../python-modules/vllm/default.nix           |  20 +-
 pkgs/os-specific/darwin/metal-cpp/default.nix |  47 +++++
 .../darwin/metal-toolchain/default.nix        |  75 ++++++++
 pkgs/top-level/config.nix                     |   4 +
 pkgs/top-level/darwin-packages.nix            |  12 ++
 pkgs/top-level/python-packages.nix            |   8 +-
 13 files changed, 564 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/vllm-metal/Cargo.lock
 create mode 100644 pkgs/development/python-modules/vllm-metal/default.nix
 create mode 100755 pkgs/development/python-modules/vllm-metal/update.sh
 create mode 100644 pkgs/development/python-modules/vllm/0007-darwin-empty-target.patch
 create mode 100644 pkgs/os-specific/darwin/metal-cpp/default.nix
 create mode 100644 pkgs/os-specific/darwin/metal-toolchain/default.nix

diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
index 842e5c8c6e48..450300fae95c 100644
--- a/pkgs/development/python-modules/mlx-lm/default.nix
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
@@ -59,7 +60,10 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  pythonImportsCheck = [ "mlx_lm" ];
+  # Metal-enabled mlx imports crash in the sandbox (No Metal device available),
+  # and the test suite fails on GPU-dependent assertions.
+  pythonImportsCheck = lib.optionals (!config.metalSupport) [ "mlx_lm" ];
+  dontUsePytestCheck = config.metalSupport;
 
   disabledTestPaths = [
     # Requires network access to huggingface.co
diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
index 7c97f38f7267..b30f732a00a3 100644
--- a/pkgs/development/python-modules/mlx-vlm/default.nix
+++ b/pkgs/development/python-modules/mlx-vlm/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
@@ -58,7 +59,10 @@ buildPythonPackage (finalAttrs: {
     uvicorn
   ];
 
-  pythonImportsCheck = [ "mlx_vlm" ];
+  # Metal-enabled mlx imports crash in the sandbox (No Metal device available),
+  # and the test suite fails on GPU-dependent assertions.
+  pythonImportsCheck = lib.optionals (!config.metalSupport) [ "mlx_vlm" ];
+  dontUsePytestCheck = config.metalSupport;
 
   nativeCheckInputs = [
     psutil
diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index d780dad3b28a..723860ca1174 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   stdenv,
   buildPythonPackage,
@@ -22,6 +23,12 @@
   # linux-only
   openblas,
 
+  # metal support (optional, darwin only)
+  metalSupport ? config.metalSupport,
+  metal-toolchain,
+  metal-cpp,
+  writableTmpDirAsHomeHook,
+
   # tests
   numpy,
   pytestCheckHook,
@@ -40,7 +47,6 @@ let
     rev = "8fa6eb65236618e28fd7710a0fba565f7faa1848";
     hash = "sha256-15FvyPOFqTOr5vdWQoPnZz+mYH919++EtghjozDlnSA=";
   };
-
 in
 buildPythonPackage (finalAttrs: {
   pname = "mlx";
@@ -63,6 +69,18 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace mlx/backend/cpu/jit_compiler.cpp \
       --replace-fail "g++" "${lib.getExe' stdenv.cc "c++"}"
+  ''
+  + lib.optionalString metalSupport ''
+    # Replace xcrun and sw_vers calls with Nix-store equivalents
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "sw_vers -productVersion" "echo ${stdenv.hostPlatform.darwinMinVersion}" \
+      --replace-fail "xcrun -sdk macosx --show-sdk-version" "echo ${stdenv.hostPlatform.darwinSdkVersion}" \
+      --replace-fail "xcrun -sdk macosx metal" "${metal-toolchain}/usr/bin/metal" \
+      --replace-fail "zsh \"-c\"" "bash \"-c\""
+    substituteInPlace cmake/extension.cmake mlx/backend/metal/make_compiled_preamble.sh mlx/backend/metal/kernels/CMakeLists.txt \
+      --replace-fail "xcrun -sdk macosx metal" "${metal-toolchain}/usr/bin/metal"
+    substituteInPlace mlx/distributed/jaccl/lib/CMakeLists.txt \
+      --replace-fail "xcrun --sdk macosx --show-sdk-version" "echo ${stdenv.hostPlatform.darwinSdkVersion}"
   '';
 
   dontUseCmakeConfigure = true;
@@ -76,17 +94,18 @@ buildPythonPackage (finalAttrs: {
 
   env = {
     PYPI_RELEASE = 1;
-    CMAKE_ARGS = toString [
-      # NOTE The `metal` command-line utility used to build the Metal kernels is not open-source.
-      # To build mlx with Metal support in Nix, you'd need to use one of the sandbox escape
-      # hatches which let you interact with a native install of Xcode, such as `composeXcodeWrapper`
-      # or by changing the upstream (e.g., https://github.com/zed-industries/zed/discussions/7016).
-      (lib.cmakeBool "MLX_BUILD_METAL" false)
-      (lib.cmakeBool "USE_SYSTEM_FMT" true)
-      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
-      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${nanobind.src}")
-      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev nlohmann_json}/include/nlohmann")
-    ];
+    CMAKE_ARGS = toString (
+      [
+        (lib.cmakeBool "MLX_BUILD_METAL" metalSupport)
+        (lib.cmakeBool "USE_SYSTEM_FMT" true)
+        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
+        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${nanobind.src}")
+        (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev nlohmann_json}/include/nlohmann")
+      ]
+      ++ lib.optionals metalSupport [
+        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_METAL_CPP" "${metal-cpp}")
+      ]
+    );
   };
 
   build-system = [
@@ -95,6 +114,12 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  nativeBuildInputs = lib.optionals metalSupport [
+    # The Metal compiler's internal clang writes its module cache to
+    # $HOME/.cache/clang/ModuleCache.
+    writableTmpDirAsHomeHook
+  ];
+
   buildInputs = [
     fmt
     nlohmann_json
@@ -105,6 +130,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "mlx" ];
 
+  # Metal-enabled builds require a GPU; tests cannot run in the Nix sandbox.
+  doCheck = !metalSupport;
+
   # Run the mlx Python test suite.
   nativeCheckInputs = [
     numpy
diff --git a/pkgs/development/python-modules/vllm-metal/Cargo.lock b/pkgs/development/python-modules/vllm-metal/Cargo.lock
new file mode 100644
index 000000000000..39a084aecb82
--- /dev/null
+++ b/pkgs/development/python-modules/vllm-metal/Cargo.lock
@@ -0,0 +1,180 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 4
+
+[[package]]
+name = "autocfg"
+version = "1.5.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
+
+[[package]]
+name = "cfg-if"
+version = "1.0.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
+
+[[package]]
+name = "heck"
+version = "0.5.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
+
+[[package]]
+name = "indoc"
+version = "2.0.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "79cf5c93f93228cf8efb3ba362535fb11199ac548a09ce117c9b1adc3030d706"
+dependencies = [
+ "rustversion",
+]
+
+[[package]]
+name = "libc"
+version = "0.2.189"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3eaf3ede3fee6db1a4c2ee091bf8a8b4dccdc6d17f656fb07896ee72867612f2"
+
+[[package]]
+name = "memoffset"
+version = "0.9.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "488016bfae457b036d996092f6cb448677611ce4449e970ceaf42695203f218a"
+dependencies = [
+ "autocfg",
+]
+
+[[package]]
+name = "once_cell"
+version = "1.21.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
+
+[[package]]
+name = "portable-atomic"
+version = "1.15.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "05c8b63e8d9609db387f0324918f81d68fe27748f084ef092fb35954d0539a85"
+
+[[package]]
+name = "proc-macro2"
+version = "1.0.107"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
+dependencies = [
+ "unicode-ident",
+]
+
+[[package]]
+name = "pyo3"
+version = "0.24.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e5203598f366b11a02b13aa20cab591229ff0a89fd121a308a5df751d5fc9219"
+dependencies = [
+ "cfg-if",
+ "indoc",
+ "libc",
+ "memoffset",
+ "once_cell",
+ "portable-atomic",
+ "pyo3-build-config",
+ "pyo3-ffi",
+ "pyo3-macros",
+ "unindent",
+]
+
+[[package]]
+name = "pyo3-build-config"
+version = "0.24.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "99636d423fa2ca130fa5acde3059308006d46f98caac629418e53f7ebb1e9999"
+dependencies = [
+ "once_cell",
+ "target-lexicon",
+]
+
+[[package]]
+name = "pyo3-ffi"
+version = "0.24.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "78f9cf92ba9c409279bc3305b5409d90db2d2c22392d443a87df3a1adad59e33"
+dependencies = [
+ "libc",
+ "pyo3-build-config",
+]
+
+[[package]]
+name = "pyo3-macros"
+version = "0.24.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "0b999cb1a6ce21f9a6b147dcf1be9ffedf02e0043aec74dc390f3007047cecd9"
+dependencies = [
+ "proc-macro2",
+ "pyo3-macros-backend",
+ "quote",
+ "syn",
+]
+
+[[package]]
+name = "pyo3-macros-backend"
+version = "0.24.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "822ece1c7e1012745607d5cf0bcb2874769f0f7cb34c4cde03b9358eb9ef911a"
+dependencies = [
+ "heck",
+ "proc-macro2",
+ "pyo3-build-config",
+ "quote",
+ "syn",
+]
+
+[[package]]
+name = "quote"
+version = "1.0.47"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
+dependencies = [
+ "proc-macro2",
+]
+
+[[package]]
+name = "rustversion"
+version = "1.0.23"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "cf54715a573b99ac80df0bc206da022bcd442c974952c7b9720069370852e21f"
+
+[[package]]
+name = "syn"
+version = "2.0.119"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
+[[package]]
+name = "target-lexicon"
+version = "0.13.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "adb6935a6f5c20170eeceb1a3835a49e12e19d792f6dd344ccc76a985ca5a6ca"
+
+[[package]]
+name = "unicode-ident"
+version = "1.0.24"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e6e4313cd5fcd3dad5cafa179702e2b244f760991f45397d14d4ebf38247da75"
+
+[[package]]
+name = "unindent"
+version = "0.2.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7264e107f553ccae879d21fbea1d6724ac785e8c3bfc762137959b5802826ef3"
+
+[[package]]
+name = "vllm-metal"
+version = "0.3.0"
+dependencies = [
+ "pyo3",
+]
diff --git a/pkgs/development/python-modules/vllm-metal/default.nix b/pkgs/development/python-modules/vllm-metal/default.nix
new file mode 100644
index 000000000000..f0e376f52ad6
--- /dev/null
+++ b/pkgs/development/python-modules/vllm-metal/default.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  python,
+
+  # nativeBuildInputs
+  clang,
+  metal-toolchain,
+  writableTmpDirAsHomeHook,
+
+  # buildInputs
+  apple-sdk,
+  libiconv,
+
+  # dependencies
+  accelerate,
+  apache-tvm-ffi,
+  fastapi,
+  llguidance,
+  mlx,
+  mlx-lm,
+  mlx-vlm,
+  nanobind,
+  numpy,
+  psutil,
+  safetensors,
+  starlette,
+  transformers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vllm-metal";
+  version = "0.3.0-unstable-2026-08-24";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vllm-project";
+    repo = "vllm-metal";
+    rev = "v0.3.0.dev20260824120553";
+    hash = "sha256-EYllRUMFw3uTGsfOl9G8yB/lLSFBrwW6OgjldIA+NuI=";
+  };
+
+  cargoRoot = ".";
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = ./Cargo.lock;
+  };
+
+  # Upstream has no Cargo.lock — copy our generated one into the source tree
+  postUnpack = ''
+    cp ${./Cargo.lock} $sourceRoot/Cargo.lock
+  '';
+
+  postPatch = ''
+    # Replace xcrun metal with Nix-store metal binary
+    substituteInPlace vllm_metal/metal/build.py \
+      --replace-fail '"xcrun", "-sdk", "macosx", "metal"' '"${metal-toolchain}/usr/bin/metal"'
+    # Replace hardcoded clang++ with Nix-store clang
+    substituteInPlace vllm_metal/metal/build.py \
+      --replace-fail '"clang++"' '"${lib.getExe' stdenv.cc "c++"}"'
+  '';
+
+  preBuild = ''
+    # Build the C++ extension and Metal shader libraries before maturin bundles them
+    ${python.interpreter} -m vllm_metal.metal.build
+  '';
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    clang
+    metal-toolchain
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    mlx
+    apple-sdk
+    nanobind
+    libiconv
+  ];
+
+  dependencies = [
+    accelerate
+    apache-tvm-ffi
+    fastapi
+    llguidance
+    mlx
+    mlx-lm
+    mlx-vlm
+    numpy
+    psutil
+    safetensors
+    starlette
+    transformers
+  ];
+
+  pythonRelaxDeps = [
+    "mlx"
+    "mlx-vlm"
+    "transformers"
+    "fastapi"
+    "apache-tvm-ffi"
+    "llguidance"
+    "nanobind"
+  ];
+
+  # Tests require a GPU and vLLM 0.26.0 (not yet available in nixpkgs)
+  doCheck = false;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "vLLM hardware plugin for Apple Silicon";
+    homepage = "https://github.com/vllm-project/vllm-metal";
+    license = lib.licenses.asl20;
+    platforms = [ "aarch64-darwin" ];
+    maintainers = [ lib.maintainers.maxbrunet ];
+  };
+})
diff --git a/pkgs/development/python-modules/vllm-metal/update.sh b/pkgs/development/python-modules/vllm-metal/update.sh
new file mode 100755
index 000000000000..bf62a941f55c
--- /dev/null
+++ b/pkgs/development/python-modules/vllm-metal/update.sh
@@ -0,0 +1,37 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p cacert cargo common-updater-scripts curl gnused jq nix
+set -euo pipefail
+
+SCRIPT_DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+
+# Fetch the latest tag from vllm-metal's GitHub repo
+LATEST_TAG=$(
+  curl -sSf "https://api.github.com/repos/vllm-project/vllm-metal/tags" \
+    | jq -r '.[0].name'
+)
+
+# Extract base version (e.g. v0.3.0.dev20260807121336 -> 0.3.0)
+BASE_VERSION=$(sed -E 's/^v([0-9]+\.[0-9]+\.[0-9]+)\..*/\1/' <<<"${LATEST_TAG}")
+
+# Extract date (e.g. 20260807 -> 2026-08-07)
+DATE_RAW=$(grep -oE '[0-9]{8}' <<<"${LATEST_TAG}")
+VERSION_DATE="${DATE_RAW:0:4}-${DATE_RAW:4:2}-${DATE_RAW:6:2}"
+
+NEW_VERSION="${BASE_VERSION}-unstable-${VERSION_DATE}"
+
+# Update version, rev, and source hash
+update-source-version \
+  python3Packages.vllm-metal \
+  "$NEW_VERSION" \
+  --rev="$LATEST_TAG"
+
+# Regenerate Cargo.lock: build the source, generate lockfile, copy it back
+SRC_DIR=$(nix build --no-link --print-out-paths .#python3Packages.vllm-metal.src)
+
+TMPDIR=$(mktemp -d)
+cp -r "$SRC_DIR"/* "$TMPDIR/"
+chmod -R u+w "$TMPDIR"
+(cd "$TMPDIR" && cargo generate-lockfile)
+cp "$TMPDIR/Cargo.lock" "$SCRIPT_DIR/Cargo.lock"
+echo "Updated Cargo.lock"
+rm -rf "$TMPDIR"
diff --git a/pkgs/development/python-modules/vllm/0007-darwin-empty-target.patch b/pkgs/development/python-modules/vllm/0007-darwin-empty-target.patch
new file mode 100644
index 000000000000..2a0064c18d6a
--- /dev/null
+++ b/pkgs/development/python-modules/vllm/0007-darwin-empty-target.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+--- a/setup.py
++++ b/setup.py
+@@ -78,8 +78,8 @@
+ 
+ 
+-if sys.platform.startswith("darwin") and VLLM_TARGET_DEVICE != "cpu":
+-    logger.warning("VLLM_TARGET_DEVICE automatically set to `cpu` due to macOS")
+-    VLLM_TARGET_DEVICE = "cpu"
++if sys.platform.startswith("darwin") and VLLM_TARGET_DEVICE not in ("cpu", "empty"):
++    logger.warning("VLLM_TARGET_DEVICE automatically set to `empty` due to macOS")
++    VLLM_TARGET_DEVICE = "empty"
+ elif not (sys.platform.startswith("linux") or sys.platform.startswith("darwin")):
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 461506e33f1c..3b441e5d02ad 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   stdenv,
   python,
@@ -104,6 +105,8 @@
   datasets,
   peft,
   timm,
+  # metal-only
+  vllm-metal,
 
   # optional-dependencies
   # audio
@@ -118,6 +121,7 @@
   rocmSupport ? torch.rocmSupport,
   rocmPackages ? { },
   gpuTargets ? [ ],
+  metalSupport ? config.metalSupport,
 }:
 
 let
@@ -269,7 +273,7 @@ let
     '';
   }) vllm-flash-attn;
 
-  cpuSupport = !cudaSupport && !rocmSupport;
+  cpuSupport = !cudaSupport && !rocmSupport && !metalSupport;
 
   # https://github.com/pytorch/pytorch/blob/v2.9.1/torch/utils/cpp_extension.py#L2407-L2410
   supportedTorchCudaCapabilities =
@@ -396,6 +400,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     ./0003-propagate-pythonpath.patch
     ./0005-drop-intel-reqs.patch
     ./0006-drop-rocm-extra-reqs.patch
+    ./0007-darwin-empty-target.patch
   ];
 
   postPatch = ''
@@ -604,6 +609,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     datasets
     peft
     timm
+  ]
+  ++ lib.optionals metalSupport [
+    vllm-metal
   ];
 
   optional-dependencies = {
@@ -656,6 +664,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   // lib.optionalAttrs cpuSupport {
     VLLM_TARGET_DEVICE = "cpu";
     FETCHCONTENT_SOURCE_DIR_ONEDNN = "${onednn.src}";
+  }
+  // lib.optionalAttrs metalSupport {
+    VLLM_TARGET_DEVICE = "empty";
   };
 
   preConfigure = ''
@@ -664,7 +675,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     export MAX_JOBS="$NIX_BUILD_CORES"
   '';
 
-  pythonImportsCheck = [ "vllm" ];
+  # Importing vllm loads all installed plugins, including vllm-metal which
+  # requires a Metal device not available in the sandbox.
+  pythonImportsCheck = lib.optionals (!metalSupport) [ "vllm" ];
   makeWrapperArgs =
     lib.optionals (cudaSupport && cudaPackages ? nccl) [
       "--set"
@@ -704,7 +717,8 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     badPlatforms = [
       # error: could not find git for clone of arm_compute-populate
       "aarch64-linux"
-
+    ]
+    ++ lib.optionals cpuSupport [
       # CMake Error at cmake/cpu_extension.cmake:188 (message):
       #   vLLM CPU backend requires AVX512, AVX2, Power9+ ISA, S390X ISA, ARMv8 or
       #   RISC-V support.
diff --git a/pkgs/os-specific/darwin/metal-cpp/default.nix b/pkgs/os-specific/darwin/metal-cpp/default.nix
new file mode 100644
index 000000000000..1f5ef84a1a91
--- /dev/null
+++ b/pkgs/os-specific/darwin/metal-cpp/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+let
+  mkMetalCpp =
+    version: hash:
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      pname = "metal-cpp";
+      inherit version;
+
+      src = fetchFromGitHub {
+        owner = "apple";
+        repo = "metal-cpp";
+        rev = "release/metal-cpp_${version}";
+        inherit hash;
+      };
+
+      dontConfigure = true;
+      dontBuild = true;
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out
+        cp -r * $out/
+        runHook postInstall
+      '';
+
+      meta = {
+        description = "C++ headers for the Metal framework";
+        homepage = "https://github.com/apple/metal-cpp";
+        license = lib.licenses.asl20;
+        platforms = lib.platforms.darwin;
+        maintainers = [ lib.maintainers.maxbrunet ];
+      };
+    });
+
+in
+lib.makeExtensible (self: {
+  metal-cpp_macOS26_iOS26 = mkMetalCpp "macOS26_iOS26" "sha256-7n2eI2lw/S+Us6l7YPAATKwcIbRRpaQ8VmES7S8ZjY8=";
+  metal-cpp_macOS26_4_iOS26_4 = mkMetalCpp "macOS26.4_iOS26.4" "sha256-Sw+8O4NtxicXYrohu8M+aMQk7hyH71O8cnAzzO6kbUw=";
+
+  # Default: matches metal-toolchain version (Xcode 26.6 bundles macOS26_iOS26)
+  metal-cpp = self.metal-cpp_macOS26_iOS26;
+})
diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
new file mode 100644
index 000000000000..d546fea97d95
--- /dev/null
+++ b/pkgs/os-specific/darwin/metal-toolchain/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  requireFile,
+}:
+
+let
+  requireMetalToolchain =
+    release: sha256:
+    let
+      xip = "Xcode_" + release + ".xip";
+      version = lib.removeSuffix "_Universal" (lib.removeSuffix "_Apple_silicon" release);
+
+      toolchain = requireFile rec {
+        name = "Metal.xctoolchain";
+        hashMode = "recursive";
+        inherit sha256;
+        message = ''
+          Unfortunately, we cannot download ${name} automatically.
+          The Metal toolchain is distributed as an Xcode component — there is no direct download URL.
+          Please download it yourself by running the following commands:
+
+          1. Download ${xip} from Apple Developer:
+             https://developer.apple.com/services-account/download?path=/Developer_Tools/Xcode_${version}/${xip}
+
+          2. Extract and set DEVELOPER_DIR:
+             open -W ${xip}
+             export DEVELOPER_DIR="$(pwd)/Xcode.app/Contents/Developer"
+
+          3. Download the Metal toolchain component:
+             xcodebuild -downloadComponent metalToolchain -exportPath /tmp/MetalExport/
+
+          4. Mount the DMG and add the toolchain to the Nix store:
+             hdiutil attach -readonly -nobrowse -mountpoint /tmp/mt /tmp/MetalExport/MetalToolchain-*.exportedBundle/Restore/*.dmg
+             nix-store --add-fixed --recursive sha256 /tmp/mt/Metal.xctoolchain
+             hdiutil detach /tmp/mt
+
+          5. Clean up:
+             rm -rf Xcode.app /tmp/MetalExport
+
+          Note: Xcode is only needed temporarily to export the Metal toolchain.
+          Once added to the Nix store, Xcode is no longer required.
+        '';
+      };
+
+      meta = {
+        description = "Apple's Metal compiler toolchain (metal, metallib)";
+        homepage = "https://developer.apple.com/xcode/";
+        license = lib.licenses.unfree;
+        platforms = lib.platforms.darwin;
+        maintainers = [ lib.maintainers.maxbrunet ];
+        hydraPlatforms = [ ];
+        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      };
+
+    in
+    toolchain.overrideAttrs (
+      oldAttrs:
+      oldAttrs
+      // {
+        pname = "metal-toolchain";
+        inherit version;
+        inherit meta;
+      }
+    );
+
+in
+lib.makeExtensible (self: {
+  inherit requireMetalToolchain;
+
+  # Metal toolchain bundled with Xcode 26.6 (Apple Silicon)
+  metal-toolchain_26_6 = requireMetalToolchain "26.6_Apple_silicon" "sha256-7/nR1TOnc3PtQxdjrL+3Trd29sHBhtwCyGkm1ao2IA4=";
+
+  # Default: latest version
+  metal-toolchain = self.metal-toolchain_26_6;
+})
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 058e383e0b7a..f0e572e84a55 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -398,6 +398,10 @@ let
       feature = "build packages with ROCm support by default";
     };
 
+    metalSupport = mkMassRebuild {
+      feature = "build packages with Metal support by default";
+    };
+
     showDerivationWarnings = mkOption {
       type = types.listOf (types.enum [ "maintainerless" ]);
       default = [ ];
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 6d6a5988c224..1fee531aac0d 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -146,6 +146,18 @@ makeScopeWithSplicing' {
         requireXcode
         ;
 
+      inherit (self.callPackage ../os-specific/darwin/metal-toolchain { })
+        metal-toolchain_26_6
+        metal-toolchain
+        requireMetalToolchain
+        ;
+
+      inherit (self.callPackage ../os-specific/darwin/metal-cpp { })
+        metal-cpp_macOS26_iOS26
+        metal-cpp_macOS26_4_iOS26_4
+        metal-cpp
+        ;
+
       # Note: Not in `package.nix` because it references files outside of the package.
       # See doc/packages/darwin-builder.section.md
       linux-builder = lib.makeOverridable (
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 560585ddbb5c..8faeaefb1761 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11001,7 +11001,9 @@ self: super: with self; {
     }
   );
 
-  mlx = callPackage ../development/python-modules/mlx { };
+  mlx = callPackage ../development/python-modules/mlx {
+    inherit (pkgs.darwin) metal-cpp metal-toolchain;
+  };
 
   mlx-lm = callPackage ../development/python-modules/mlx-lm { };
 
@@ -22223,6 +22225,10 @@ self: super: with self; {
 
   vllm = callPackage ../development/python-modules/vllm { };
 
+  vllm-metal = callPackage ../development/python-modules/vllm-metal {
+    inherit (pkgs.darwin) metal-toolchain;
+  };
+
   vmas = callPackage ../development/python-modules/vmas { };
 
   vmprof = callPackage ../development/python-modules/vmprof { };
