From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fastflowlm: init at 0.9.46
Date: Sat, 24 Oct 2026 20:31:52 +0000
Message-ID: <578489.patch.1f24460ba1a7@nixpkgs.nixlore.dev>
In-Reply-To: <578489@nixpkgs.nixlore.dev>
References: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489/commits/1f24460ba1a72972800829335b25fa785ab7ebd4
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastflowlm/package.nix        | 112 ++++++++++++++++++
 .../fastflowlm/use-external-tokenizers.patch  |  32 +++++
 2 files changed, 144 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastflowlm/package.nix
 create mode 100644 pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch

diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix
new file mode 100644
index 000000000000..be37f863a2a9
--- /dev/null
+++ b/pkgs/by-name/fa/fastflowlm/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  cmake,
+  ninja,
+  pkg-config,
+  boost,
+  curl,
+  cargo,
+  ffmpeg,
+  openxr-loader,
+  libuuid,
+  libdrm,
+  fftw,
+  fftwFloat,
+  fftwLongDouble,
+  tokenizers-cpp,
+  xrt,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastflowlm";
+  version = "0.9.46";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "FastFlowLM";
+    repo = "FastFlowLM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/Gfx0uObOnbqn2V54AeK/SLZ9arsGSJDg2tk4B3V9aw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  patches = [
+    ./use-external-tokenizers.patch
+  ];
+
+  # Disable symlink creation that tries to write to /usr/local/bin
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'if(NOT WIN32 AND NOT FLM_PORTABLE_BUILD AND NOT CMAKE_INSTALL_PREFIX STREQUAL "/usr" AND NOT CMAKE_INSTALL_PREFIX STREQUAL "/usr/local")' \
+        'if(FALSE)'
+  '';
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cargo
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    ffmpeg
+    fftw
+    fftwFloat
+    fftwLongDouble
+    libdrm
+    libuuid
+    openxr-loader
+    tokenizers-cpp
+    # tokenizers-cpp.tokenizers-c
+    xrt.xdna
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "TOKENIZERS_CPP_LIB_PATH" "${lib.getLib tokenizers-cpp}/lib/libtokenizers_cpp.a")
+    (lib.cmakeFeature "TOKENIZERS_CPP_INCLUDE_PATH" "${lib.getDev tokenizers-cpp}/include")
+    (lib.cmakeFeature "TOKENIZERS_C_LIB_PATH" "${lib.getLib tokenizers-cpp.tokenizers-c}/lib/libtokenizers_c.a")
+    (lib.cmakeFeature "FLM_VERSION" finalAttrs.version)
+    (lib.cmakeFeature "NPU_VERSION" finalAttrs.version)
+    (lib.cmakeFeature "XRT_INCLUDE_DIR" "${lib.getDev xrt.xdna}/include")
+    (lib.cmakeFeature "XRT_LIB_DIR" "${lib.getLib xrt.xdna}/lib")
+  ];
+
+  env.NIX_LDFLAGS = toString [
+    "-L${lib.getLib tokenizers-cpp.tokenizers-c}/lib"
+    "-ltokenizers_c"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "High-performance LLM inference engine for AMD Ryzen AI NPUs";
+    homepage = "https://fastflowlm.com";
+    downloadPage = "https://github.com/FastFlowLM/FastFlowLM";
+    changelog = "https://github.com/FastFlowLM/FastFlowLM/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      unfree
+    ];
+    maintainers = with lib.maintainers; [ JohnMolotov ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "flm";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch b/pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch
new file mode 100644
index 000000000000..b2c16e9c10e2
--- /dev/null
+++ b/pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch
@@ -0,0 +1,32 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 5536c75..7e916f4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -254,16 +254,20 @@ else()
+ endif()
+ 
+ # ———————————————————————————————————————————————
+-# Add tokenizers-cpp subproject
++# Add tokenizers-cpp pre-built package
+ # ———————————————————————————————————————————————
+-# Ensure C++17 is available for tokenizers-cpp
+-if(CMAKE_CXX_STANDARD LESS 17)
+-    set(CMAKE_CXX_STANDARD 17)
++if(NOT DEFINED TOKENIZERS_CPP_LIB_PATH)
++    message(FATAL_ERROR "TOKENIZERS_CPP_LIB_PATH must be set to the path of the pre-built libtokenizers_cpp.a")
++endif()
++if(NOT DEFINED TOKENIZERS_CPP_INCLUDE_PATH)
++    message(FATAL_ERROR "TOKENIZERS_CPP_INCLUDE_PATH must be set to the tokenizers-cpp include directory")
+ endif()
+ 
+-add_subdirectory(${CMAKE_SOURCE_DIR}/../third_party/tokenizers-cpp
+-                 ${CMAKE_BINARY_DIR}/tokenizers-cpp
+-                 EXCLUDE_FROM_ALL)
++add_library(tokenizers_cpp STATIC IMPORTED)
++set_target_properties(tokenizers_cpp PROPERTIES
++    IMPORTED_LOCATION ${TOKENIZERS_CPP_LIB_PATH}
++    INTERFACE_INCLUDE_DIRECTORIES ${TOKENIZERS_CPP_INCLUDE_PATH}
++)
+ 
+ # ———————————————————————————————————————————————
+ # Gather your sources
