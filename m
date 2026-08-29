From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx: add optional Metal support
Date: Sat, 29 Aug 2026 15:42:42 +0000
Message-ID: <557732.patch.1ce63ed04868@nixpkgs.nixlore.dev>
In-Reply-To: <557732@nixpkgs.nixlore.dev>
References: <557732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557732/commits/1ce63ed0486861432c7a997b763c1f1a04b202b8
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add metal-cpp multi-version package matching Xcode releases
- Add config.metalSupport option to nixpkgs config (like cudaSupport/rocmSupport)
- Add metalSupport parameter to mlx, mlx-lm, and mlx-vlm for config-based
  gating of Metal builds, import checks, and tests (Metal device unavailable
  in sandbox)

Assisted-by: OpenCode (GLM 5.2)
---
 .../python-modules/mlx-lm/default.nix         |   6 +-
 .../python-modules/mlx-vlm/default.nix        |   6 +-
 .../python-modules/mlx/default.nix            |  52 ++++++--
 pkgs/os-specific/darwin/metal-cpp/default.nix |  47 +++++++
 .../darwin/metal-toolchain/default.nix        | 117 ++++++++++++++++++
 pkgs/top-level/config.nix                     |   4 +
 pkgs/top-level/darwin-packages.nix            |  12 ++
 pkgs/top-level/python-packages.nix            |   4 +-
 8 files changed, 233 insertions(+), 15 deletions(-)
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
index 62375d7a6a56..757fd6ca9c7e 100644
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
index b770454ed13d..e982585d68c1 100644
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
   openblasCompat,
 
+  # metal support (optional, darwin only)
+  metalSupport ? config.metalSupport,
+  metal-toolchain,
+  metal-cpp,
+  writableTmpDirAsHomeHook,
+
   # tests
   callPackage,
   numpy,
@@ -38,7 +45,6 @@ let
     rev = "8fa6eb65236618e28fd7710a0fba565f7faa1848";
     hash = "sha256-15FvyPOFqTOr5vdWQoPnZz+mYH919++EtghjozDlnSA=";
   };
-
 in
 buildPythonPackage (finalAttrs: {
   pname = "mlx";
@@ -61,6 +67,18 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace mlx/backend/cpu/jit_compiler.cpp \
       --replace-fail "g++" "${lib.getExe' stdenv.cc "c++"}"
+  ''
+  + lib.optionalString metalSupport ''
+    # Replace xcrun and sw_vers calls with Nix-store equivalents
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "sw_vers -productVersion" "echo ${stdenv.hostPlatform.darwinMinVersion}" \
+      --replace-fail "xcrun -sdk macosx --show-sdk-version" "echo ${stdenv.hostPlatform.darwinSdkVersion}" \
+      --replace-fail "xcrun -sdk macosx metal" "${metal-toolchain}/bin/metal" \
+      --replace-fail "zsh \"-c\"" "bash \"-c\""
+    substituteInPlace cmake/extension.cmake mlx/backend/metal/make_compiled_preamble.sh mlx/backend/metal/kernels/CMakeLists.txt \
+      --replace-fail "xcrun -sdk macosx metal" "${metal-toolchain}/bin/metal"
+    substituteInPlace mlx/distributed/jaccl/lib/CMakeLists.txt \
+      --replace-fail "xcrun --sdk macosx --show-sdk-version" "echo ${stdenv.hostPlatform.darwinSdkVersion}"
   '';
 
   dontUseCmakeConfigure = true;
@@ -74,17 +92,18 @@ buildPythonPackage (finalAttrs: {
 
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
-      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${nanobind_3.src}")
-      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev nlohmann_json}/include/nlohmann")
-    ];
+    CMAKE_ARGS = toString (
+      [
+        (lib.cmakeBool "MLX_BUILD_METAL" metalSupport)
+        (lib.cmakeBool "USE_SYSTEM_FMT" true)
+        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
+        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${nanobind_3.src}")
+        (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev nlohmann_json}/include/nlohmann")
+      ]
+      ++ lib.optionals metalSupport [
+        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_METAL_CPP" "${metal-cpp}")
+      ]
+    );
   };
 
   build-system = [
@@ -93,6 +112,12 @@ buildPythonPackage (finalAttrs: {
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
@@ -104,6 +129,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "mlx" ];
 
+  # Metal-enabled builds require a GPU; tests cannot run in the Nix sandbox.
+  doCheck = !metalSupport;
+
   # Run the mlx Python test suite.
   nativeCheckInputs = [
     numpy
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
index 000000000000..1c1cf5d04736
--- /dev/null
+++ b/pkgs/os-specific/darwin/metal-toolchain/default.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenvNoCC,
+  requireFile,
+}:
+
+let
+  requireMetalToolchain =
+    {
+      release,
+      sha256,
+      buildVersion ? null,
+    }:
+    let
+      xip = "Xcode_" + release + ".xip";
+      version = lib.removeSuffix "_Universal" (lib.removeSuffix "_Apple_silicon" release);
+      downloadCommand =
+        "xcodebuild -downloadComponent metalToolchain -exportPath /tmp/MetalExport/"
+        + lib.optionalString (buildVersion != null) " -buildVersion ${buildVersion}";
+      exportedBundle = "/tmp/MetalExport/MetalToolchain-${
+        if buildVersion != null then buildVersion else "*"
+      }.exportedBundle";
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
+             ${downloadCommand}
+
+          4. Mount the DMG and add the toolchain to the Nix store:
+             hdiutil attach -readonly -nobrowse -mountpoint /tmp/mt ${exportedBundle}/Restore/*.dmg
+             nix-store --add-fixed --recursive sha256 /tmp/mt/Metal.xctoolchain
+             hdiutil detach /tmp/mt
+
+          5. Clean up:
+             rm -rf Xcode.app /tmp/MetalExport
+
+          Note: Xcode is only needed temporarily to export the Metal toolchain.
+          Once added to the Nix store, Xcode is no longer required.
+          If Xcode is already installed, steps 1-2 can be skipped: any
+          xcodebuild can download the component with -buildVersion ${
+            if buildVersion != null then buildVersion else "<build version>"
+          }
+
+          If the hash does not match, you exported a different Metal toolchain.
+          Build your own with:
+          pkgs.darwin.requireMetalToolchain {
+            release = "<your Xcode version>";
+            buildVersion = "<printed by xcodebuild after the download>";
+            sha256 = "<your export's hash>";
+          }
+          The hash is printed by: nix hash path --sri /tmp/mt/Metal.xctoolchain
+          Please also open a PR to nixpkgs adding an entry with your
+          version, build version and hash.
+        '';
+      };
+    in
+    stdenvNoCC.mkDerivation {
+      pname = "metal-toolchain";
+      inherit version;
+
+      dontUnpack = true;
+      dontBuild = true;
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out/Library/Developer/Toolchains
+        ln -s ${toolchain}/usr/bin $out/bin
+        ln -s ${toolchain}/usr/share $out/share
+        ln -s ${toolchain} $out/Library/Developer/Toolchains/Metal.xctoolchain
+
+        runHook postInstall
+      '';
+
+      meta = {
+        description = "Apple's Metal compiler toolchain (metal, metallib)";
+        homepage = "https://developer.apple.com/metal/tools/";
+        license = lib.licenses.unfree;
+        platforms = lib.platforms.darwin;
+        mainProgram = "metal";
+        maintainers = [
+          lib.maintainers.DimitarNestorov
+          lib.maintainers.maxbrunet
+        ];
+        hydraPlatforms = [ ];
+        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      };
+    };
+
+in
+lib.makeExtensible (self: {
+  inherit requireMetalToolchain;
+
+  # Metal toolchain 32023.883 (Xcode 26.6, Apple Silicon)
+  metal-toolchain_26_6 = self.requireMetalToolchain {
+    release = "26.6_Apple_silicon";
+    sha256 = "sha256-7/nR1TOnc3PtQxdjrL+3Trd29sHBhtwCyGkm1ao2IA4=";
+    buildVersion = "17F109";
+  };
+
+  # Default: latest version
+  metal-toolchain = self.metal-toolchain_26_6;
+})
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4ac87eefe5cd..c69d3b8e68e1 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -407,6 +407,10 @@ let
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
index e59c0e123cb4..d05631b2ab89 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -148,6 +148,18 @@ makeScopeWithSplicing' {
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
index 46aabeeefd87..c8a3f20bf46f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11106,7 +11106,9 @@ self: super: with self; {
     }
   );
 
-  mlx = callPackage ../development/python-modules/mlx { };
+  mlx = callPackage ../development/python-modules/mlx {
+    inherit (pkgs.darwin) metal-cpp metal-toolchain;
+  };
 
   mlx-bin = callPackage ../development/python-modules/mlx/bin.nix { };
 
