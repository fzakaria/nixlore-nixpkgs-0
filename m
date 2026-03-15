From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] depthai-core: init at 3.5.0
Date: Sun, 15 Mar 2026 21:17:15 +0000
Message-ID: <500215.patch.876fedc7ccbe@nixpkgs.nixlore.dev>
In-Reply-To: <500215@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215/commits/876fedc7ccbe21f847ea8979f1bfa9df510158c5
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthai-core/0001-gcc15.patch | 172 +++++++++++++++++
 .../de/depthai-core/0002-cmake-fixes.patch    |  80 ++++++++
 .../de/depthai-core/0003-httplib-fixes.patch  |  13 ++
 pkgs/by-name/de/depthai-core/package.nix      | 179 ++++++++++++++++++
 4 files changed, 444 insertions(+)
 create mode 100644 pkgs/by-name/de/depthai-core/0001-gcc15.patch
 create mode 100644 pkgs/by-name/de/depthai-core/0002-cmake-fixes.patch
 create mode 100644 pkgs/by-name/de/depthai-core/0003-httplib-fixes.patch
 create mode 100644 pkgs/by-name/de/depthai-core/package.nix

diff --git a/pkgs/by-name/de/depthai-core/0001-gcc15.patch b/pkgs/by-name/de/depthai-core/0001-gcc15.patch
new file mode 100644
index 000000000000..95c11bb4348c
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0001-gcc15.patch
@@ -0,0 +1,172 @@
+diff --git a/src/pipeline/Pipeline.cpp b/src/pipeline/Pipeline.cpp
+index aa961ba2b..eba9a9fa2 100644
+--- a/src/pipeline/Pipeline.cpp
++++ b/src/pipeline/Pipeline.cpp
+@@ -1033,20 +1033,20 @@ std::vector<uint8_t> PipelineImpl::loadResourceCwd(fs::path uri, fs::path cwd, b
+         {"asset",
+          [moveAsset](PipelineImpl& p, const fs::path& uri) -> std::vector<uint8_t> {
+              // First check the pipeline asset manager
+-             auto asset = p.assetManager.get(uri.u8string());
++             auto asset = p.assetManager.get(uri.string());
+              if(asset != nullptr) {
+                  if(moveAsset) {
+-                     p.assetManager.remove(uri.u8string());
++                     p.assetManager.remove(uri.string());
+                      return std::move(asset->data);
+                  }
+                  return asset->data;
+              }
+              for(auto& node : p.nodes) {
+                  auto& assetManager = node->getAssetManager();
+-                 auto asset = assetManager.get(uri.u8string());
++                 auto asset = assetManager.get(uri.string());
+                  if(asset != nullptr) {
+                      if(moveAsset) {
+-                         assetManager.remove(uri.u8string());
++                         assetManager.remove(uri.string());
+                          return std::move(asset->data);
+                      }
+                      return asset->data;
+@@ -1060,7 +1060,7 @@ std::vector<uint8_t> PipelineImpl::loadResourceCwd(fs::path uri, fs::path cwd, b
+     for(const auto& handler : protocolHandlers) {
+         std::string protocolPrefix = std::string(handler.protocol) + ":";
+ 
+-        if(uri.u8string().find(protocolPrefix) == 0) {
++        if(uri.string().find(protocolPrefix) == 0) {
+             // // protocol matches, resolve URI and call handler
+             // std::filesystem::path path(uri.substr(protocolPrefix.size()));
+             // // Create full path, and normalize
+@@ -1073,9 +1073,9 @@ std::vector<uint8_t> PipelineImpl::loadResourceCwd(fs::path uri, fs::path cwd, b
+             fs::path path;
+             if(protocolPrefix == "asset:") {
+                 auto absUri = getAbsUri(uri, cwd);
+-                path = static_cast<fs::path>(absUri.u8string().substr(protocolPrefix.size()));
++                path = static_cast<fs::path>(absUri.string().substr(protocolPrefix.size()));
+             } else {
+-                path = static_cast<fs::path>(uri.u8string().substr(protocolPrefix.size()));
++                path = static_cast<fs::path>(uri.string().substr(protocolPrefix.size()));
+             }
+             return handler.handle(*this, path);
+         }
+diff --git a/src/pipeline/node/BenchmarkIn.cpp b/src/pipeline/node/BenchmarkIn.cpp
+index 6b6697e10..e969f2457 100644
+--- a/src/pipeline/node/BenchmarkIn.cpp
++++ b/src/pipeline/node/BenchmarkIn.cpp
+@@ -113,11 +113,11 @@ void BenchmarkIn::run() {
+             }
+ 
+             // Decide how to log (warn or info) once, then do all the logs
+-            auto logFunc = [&](auto fmt, auto... args) {
++            auto logFunc = [&](const char* fmt, auto&&... args) {
+                 if(properties.logReportsAsWarnings) {
+-                    logger->warn(fmt, std::forward<decltype(args)>(args)...);
++                    logger->warn(fmt::runtime(fmt), std::forward<decltype(args)>(args)...);
+                 } else {
+-                    logger->trace(fmt, std::forward<decltype(args)>(args)...);
++                    logger->trace(fmt::runtime(fmt), std::forward<decltype(args)>(args)...);
+                 }
+             };
+ 
+diff --git a/src/pipeline/node/Script.cpp b/src/pipeline/node/Script.cpp
+index 38b6705b0..578eeb5fd 100644
+--- a/src/pipeline/node/Script.cpp
++++ b/src/pipeline/node/Script.cpp
+@@ -18,7 +18,7 @@ void Script::setScriptPath(const std::filesystem::path& path, const std::string&
+     properties.scriptUri = assetManager.set("__script", path)->getRelativeUri();
+     scriptPath = path;
+     if(name.empty()) {
+-        properties.scriptName = path.u8string();
++        properties.scriptName = path.string();
+     } else {
+         properties.scriptName = name;
+     }
+diff --git a/src/utility/ErrorMacros.hpp b/src/utility/ErrorMacros.hpp
+index 129397a89..db70bc302 100644
+--- a/src/utility/ErrorMacros.hpp
++++ b/src/utility/ErrorMacros.hpp
+@@ -34,7 +34,7 @@
+ 
+ #define DAI_CHECK_V(A, M, ...) \
+     if(!(A)) { \
+-        throw std::runtime_error(fmt::format( M, ##__VA_ARGS__ )); \
++        throw std::runtime_error(fmt::format(fmt::runtime(M), ##__VA_ARGS__)); \
+     }
+ 
+ // clang-format on
+diff --git a/src/utility/Logging.hpp b/src/utility/Logging.hpp
+index 2412d48f8..764fcc91b 100644
+--- a/src/utility/Logging.hpp
++++ b/src/utility/Logging.hpp
+@@ -39,43 +39,43 @@ inline spdlog::level::level_enum get_level() {
+     return Logging::getInstance().logger.level();
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void log(spdlog::source_loc source, spdlog::level::level_enum lvl, const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void log(spdlog::source_loc source, spdlog::level::level_enum lvl, fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.log(source, lvl, fmt, std::forward<Args>(args)...);
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void log(spdlog::level::level_enum lvl, const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void log(spdlog::level::level_enum lvl, fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.log(spdlog::source_loc{}, lvl, fmt, std::forward<Args>(args)...);
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void trace(const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void trace(fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.trace(fmt, std::forward<Args>(args)...);
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void debug(const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void debug(fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.debug(fmt, std::forward<Args>(args)...);
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void info(const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void info(fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.info(fmt, std::forward<Args>(args)...);
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void warn(const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void warn(fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.warn(fmt, std::forward<Args>(args)...);
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void error(const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void error(fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.error(fmt, std::forward<Args>(args)...);
+ }
+ 
+-template <typename FormatString, typename... Args>
+-inline void critical(const FormatString& fmt, Args&&... args) {
++template <typename... Args>
++inline void critical(fmt::format_string<Args...> fmt, Args&&... args) {
+     Logging::getInstance().logger.critical(fmt, std::forward<Args>(args)...);
+ }
+ 
+diff --git a/src/utility/ObjectTrackerImpl.cpp b/src/utility/ObjectTrackerImpl.cpp
+index c278082d5..386c9a463 100644
+--- a/src/utility/ObjectTrackerImpl.cpp
++++ b/src/utility/ObjectTrackerImpl.cpp
+@@ -855,7 +855,7 @@ std::tuple<std::vector<Eigen::Matrix<int, 1, 2>>, std::vector<int>, std::vector<
+     Eigen::MatrixXf inertia_X_ = inertia_X.replicate(1, X.cols());
+     Eigen::MatrixXf diff_angle_cos = inertia_X_.array() * X.array() + inertia_Y_.array() * Y.array();
+ 
+-    diff_angle_cos = (diff_angle_cos.array().min(1).max(-1)).matrix();
++    diff_angle_cos = (diff_angle_cos.array().min(1.0f).max(-1.0f)).matrix();
+ 
+     Eigen::MatrixXf diff_angle = Eigen::acos(diff_angle_cos.array());
+ 
diff --git a/pkgs/by-name/de/depthai-core/0002-cmake-fixes.patch b/pkgs/by-name/de/depthai-core/0002-cmake-fixes.patch
new file mode 100644
index 000000000000..4e2d27cac796
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0002-cmake-fixes.patch
@@ -0,0 +1,80 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b8d15f865..63d2cfcc1 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -830,9 +830,6 @@ endif()
+ target_link_libraries(${TARGET_CORE_NAME}
+     PUBLIC
+         nlohmann_json::nlohmann_json
+-        libnop
+-    INTERFACE
+-        XLinkPublic
+     PRIVATE
+         fmt::fmt
+         yaml-cpp::yaml-cpp
+@@ -845,8 +842,7 @@ target_link_libraries(${TARGET_CORE_NAME}
+         httplib::httplib
+         semver::semver
+         magic_enum::magic_enum
+-        liblzma::liblzma
+-        lz4::lz4
++        lz4
+         Eigen3::Eigen
+ )
+ 
+@@ -902,6 +898,7 @@ target_compile_definitions(${TARGET_CORE_NAME}
+ if(DEPTHAI_ENABLE_LIBUSB)
+     target_compile_definitions(${TARGET_CORE_NAME} PRIVATE DEPTHAI_ENABLE_LIBUSB)
+     target_compile_definitions(${TARGET_CORE_NAME} PRIVATE DEPTHAI_HAVE_LIBUSB_SUPPORT)
++    target_link_libraries(depthai-core PRIVATE PkgConfig::LIBUSB)
+     set(DEPTHAI_HAVE_LIBUSB_SUPPORT ON)
+ endif()
+ 
+@@ -972,7 +969,7 @@ macro(add_runtime_dependencies depending_target dependency)
+     endif()
+ endmacro()
+ # Add libusb dll in build time
+-add_runtime_dependencies(${TARGET_CORE_NAME} usb-1.0)
++add_runtime_dependencies(${TARGET_CORE_NAME} PkgConfig::LIBUSB)
+ # Add dynamic calibration dll in build time
+ if(DEPTHAI_DYNAMIC_CALIBRATION_SUPPORT)
+     add_runtime_dependencies(${TARGET_CORE_NAME} dynamic_calibration_imported)
+diff --git a/cmake/depthaiDependencies.cmake b/cmake/depthaiDependencies.cmake
+index 578a1bcef..9c1c6928e 100644
+--- a/cmake/depthaiDependencies.cmake
++++ b/cmake/depthaiDependencies.cmake
+@@ -47,7 +47,6 @@ if(NOT CONFIG_MODE OR (CONFIG_MODE AND NOT DEPTHAI_SHARED_LIBS))
+     endif()
+     # libarchive for firmware packages
+     find_package(LibArchive ${_QUIET}  REQUIRED)
+-    find_package(liblzma ${_QUIET} CONFIG REQUIRED)
+     # httplib for Gate communication
+     find_package(httplib ${_QUIET} CONFIG REQUIRED)
+     # ZLIB for compressing Apps
+@@ -179,24 +178,11 @@ set(BUILD_SHARED_LIBS OFF)
+ set(XLINK_ENABLE_LIBUSB ${DEPTHAI_ENABLE_LIBUSB} CACHE BOOL "Enable libusb" FORCE)
+ set(XLINK_INSTALL_PUBLIC_ONLY ON CACHE BOOL "Install only public headers" FORCE)
+ if(DEPTHAI_ENABLE_LIBUSB)
+-    find_package(usb-1.0 ${_QUIET} CONFIG REQUIRED)
+-endif()
+-if(DEPTHAI_XLINK_LOCAL AND (NOT CONFIG_MODE))
+-    add_subdirectory("${DEPTHAI_XLINK_LOCAL}" ${CMAKE_CURRENT_BINARY_DIR}/XLink)
+-else()
+-    FetchContent_Declare(
+-        XLink
+-        GIT_REPOSITORY https://github.com/luxonis/XLink.git
+-        GIT_TAG        f001d710be6a4010db913510da08caaa3a58466c
+-    )
+-
+-    FetchContent_MakeAvailable(
+-        XLink
+-    )
++  find_package(PkgConfig REQUIRED)
++  pkg_check_modules(LIBUSB REQUIRED IMPORTED_TARGET libusb-1.0)
+ endif()
+ set(BUILD_SHARED_LIBS "${_BUILD_SHARED_LIBS_SAVED}")
+ unset(_BUILD_SHARED_LIBS_SAVED)
+-list(APPEND targets_to_export XLinkPublic)
+ 
+ # OpenCV 4 - (optional)
+ message("DEPTHAI_OPENCV_SUPPORT: ${DEPTHAI_OPENCV_SUPPORT}")
diff --git a/pkgs/by-name/de/depthai-core/0003-httplib-fixes.patch b/pkgs/by-name/de/depthai-core/0003-httplib-fixes.patch
new file mode 100644
index 000000000000..be5523a9f792
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0003-httplib-fixes.patch
@@ -0,0 +1,13 @@
+diff --git a/src/device/DeviceGate.cpp b/src/device/DeviceGate.cpp
+index 7e9075bbb..afebf5fcf 100644
+--- a/src/device/DeviceGate.cpp
++++ b/src/device/DeviceGate.cpp
+@@ -257,7 +257,7 @@ bool DeviceGate::HTTPImpl::createSession(
+             }
+ 
+             // TODO(themarpe) - Inefficient
+-            httplib::MultipartFormDataItems items = {
++            httplib::UploadFormDataItems items = {
+                 {"file", std::string(package.begin(), package.end()), "depthai-device-kb-fwp.tar.xz", "application/octet-stream"},
+             };
+ 
diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
new file mode 100644
index 000000000000..6806c5b69b79
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/package.nix
@@ -0,0 +1,179 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  apriltag,
+  argparse,
+  backward-cpp,
+  boost,
+  bzip2,
+  catch2_3,
+  clang-tools,
+  depthai-data,
+  eigen,
+  fmt,
+  fp16,
+  gcc-unwrapped,
+  git,
+  httplib,
+  jsoncpp,
+  libarchive,
+  libcpr,
+  libnop,
+  libusb1,
+  lz4,
+  magic-enum,
+  neargye-semver,
+  nlohmann_json,
+  opencv4,
+  openssl,
+  pcl,
+  protobuf_21,
+  python3Packages,
+  spdlog,
+  trompeloeil,
+  websocketpp,
+  yaml-cpp,
+  xlink,
+  xtensor,
+  xz,
+  zlib,
+  buildExamples ? false,
+  buildPython ? true,
+  buildTests ? false,
+  basaltSupport ? false,
+  opencvSupport ? true,
+  pclSupport ? true,
+  rtabmapSupport ? false,
+  xtensorSupport ? true,
+}:
+
+let
+  catch2_3WithSharedLibs = catch2_3.overrideAttrs (oldAttrs: {
+    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
+      (lib.cmakeBool "BUILD_SHARED_LIBS" (!(stdenv.hostPlatform.isStatic)))
+    ];
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "depthai-core";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "luxonis";
+    repo = "depthai-core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xThLfY+XsC96v5/k5exzpI4K1u4bXbZ55OD1pexMK0U=";
+    fetchSubmodules = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    ./0001-gcc15.patch
+    ./0002-cmake-fixes.patch
+    ./0003-httplib-fixes.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    clang-tools
+    git
+    pkg-config
+  ];
+
+  buildInputs = [
+    apriltag
+    argparse
+    backward-cpp
+    bzip2
+    boost
+    catch2_3WithSharedLibs
+    depthai-data
+    eigen
+    fmt
+    fp16
+    gcc-unwrapped.lib
+    httplib
+    jsoncpp
+    libarchive
+    libcpr
+    libnop
+    libusb1
+    lz4
+    magic-enum
+    neargye-semver
+    nlohmann_json
+    openssl
+    pcl
+    protobuf_21
+    spdlog
+    trompeloeil
+    websocketpp
+    xlink
+    xtensor
+    xz
+    yaml-cpp
+    zlib
+  ]
+  ++ lib.optional opencvSupport (
+    opencv4.override {
+      enableGtk2 = true;
+      enableGtk3 = true;
+    }
+  );
+
+  propagatedBuildInputs = lib.optionals buildPython (
+    with python3Packages;
+    [
+      numpy
+      pybind11
+    ]
+  );
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!(stdenv.hostPlatform.isStatic)))
+
+    (lib.cmakeBool "DEPTHAI_VCPKG_INTERNAL_ONLY" false)
+    (lib.cmakeBool "DEPTHAI_BOOTSTRAP_VCPKG" false)
+
+    # Depend on internet access
+    (lib.cmakeBool "DEPTHAI_DYNAMIC_CALIBRATION_SUPPORT" false)
+    (lib.cmakeBool "DEPTHAI_ENABLE_REMOTE_CONNECTION" false)
+    (lib.cmakeBool "DEPTHAI_FETCH_ARTIFACTS" false)
+
+    # Do not have CMake file under /lib
+    (lib.cmakeBool "DEPTHAI_ENABLE_CURL" false)
+    (lib.cmakeBool "DEPTHAI_ENABLE_MP4V2" false)
+
+    (lib.cmakeBool "DEPTHAI_BUILD_EXAMPLES" buildExamples)
+    (lib.cmakeBool "DEPTHAI_BUILD_PYTHON" buildPython)
+    (lib.cmakeBool "DEPTHAI_BUILD_TESTS" buildTests)
+    (lib.cmakeBool "DEPTHAI_BASALT_SUPPORT" basaltSupport)
+    (lib.cmakeBool "DEPTHAI_OPENCV_SUPPORT" opencvSupport)
+    (lib.cmakeBool "DEPTHAI_PCL_SUPPORT" pclSupport)
+    (lib.cmakeBool "DEPTHAI_RTABMAP_SUPPORT" rtabmapSupport)
+    (lib.cmakeBool "DEPTHAI_XTENSOR_SUPPORT" xtensorSupport)
+  ];
+
+  postPatch = ''
+    mkdir -p $TMP/source/build/resources
+    cp ${depthai-data}/share/resources/* $TMP/source/build/resources
+  '';
+
+  meta = {
+    description = "DepthAI C++ library for interfacing with Luxonis DepthAI hardware.";
+    homepage = "https://github.com/luxonis/depthai-core";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      amronos
+    ];
+  };
+})
