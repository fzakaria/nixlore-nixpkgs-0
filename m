From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xrt: init at 2.21.75
Date: Mon, 27 Apr 2026 01:42:12 +0000
Message-ID: <513841.patch.3e93e86619f2@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841/commits/3e93e86619f2a1e86007270361b64bc151040655
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../by-name/xr/xrt-amdxdna-plugin/package.nix | 120 ++++++++++++
 pkgs/by-name/xr/xrt/package.nix               | 179 ++++++++++++++++++
 pkgs/by-name/xr/xrt/xdna.nix                  |  29 +++
 3 files changed, 328 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrt-amdxdna-plugin/package.nix
 create mode 100644 pkgs/by-name/xr/xrt/package.nix
 create mode 100644 pkgs/by-name/xr/xrt/xdna.nix

diff --git a/pkgs/by-name/xr/xrt-amdxdna-plugin/package.nix b/pkgs/by-name/xr/xrt-amdxdna-plugin/package.nix
new file mode 100644
index 000000000000..b729b784ac85
--- /dev/null
+++ b/pkgs/by-name/xr/xrt-amdxdna-plugin/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+
+  # nativeBuildInputs
+  cmake,
+  gawk,
+  gitMinimal,
+  pkg-config,
+  python3,
+
+  xrt,
+  boost,
+  libdrm,
+  libuuid,
+  libelf,
+  ocl-icd,
+  opencl-headers,
+  ncurses,
+  libxml2,
+  yaml-cpp,
+  openssl,
+  rapidjson,
+  protobuf,
+  systemd,
+  libsystemtap,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrt-amdxdna-plugin";
+  inherit (xrt) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "amd";
+    repo = "xdna-driver";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-bBiI42bwap6O59MQdIylX7uz+fLUF75RTyNWTJfAFds=";
+  };
+
+  patches = [
+    # `std::memory_order` is a scoped enum since C++20 (needed for abseil)
+    (fetchpatch2 {
+      name = "fix-compilation-errors-with-gcc-16.patch";
+      url = "https://github.com/amd/xdna-driver/commit/72ac6dab9f283d9000ae140fc41908fa3393bc21.patch?full_index=1";
+      hash = "sha256-mXxKNY2miHMDcF4ouCIDFB9claBHhrxcio+8huPFgys=";
+    })
+    # Allow passing the distribution (LINUX_FLAVOR) to the bundled XRT instead of reading
+    # /etc/os-release
+    (fetchpatch2 {
+      name = "xrt-allow-overriding-linux-flavor.patch";
+      url = "https://github.com/Xilinx/XRT/commit/77d7a16ae16c5067a81b9a635e159d81052155f6.patch?full_index=1";
+      stripLen = 1;
+      extraPrefix = "xrt/";
+      hash = "sha256-mA2G0xHUG9LO+RZ8q2hCfFv53eJVRRwwYOdkavD7AvU=";
+    })
+  ];
+
+  # XDNA_BIN_DIR holds a second copy of the built libraries "for quick testing" at an absolute
+  # path, which CMake installs below the prefix. Point it at the prefix itself instead.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'set(XDNA_BIN_DIR      /bins)' \
+        'set(XDNA_BIN_DIR      .)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gawk
+    gitMinimal
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    boost
+    libdrm
+    libelf
+    libsystemtap
+    libuuid
+    libxml2
+    ncurses
+    ocl-icd
+    opencl-headers
+    openssl
+    protobuf
+    rapidjson
+    systemd
+    yaml-cpp
+  ];
+
+  cmakeFlags = [
+    # The bundled XRT derives its own install directories by appending CMAKE_INSTALL_*DIR to the
+    # prefix, so the absolute values set by the cmake setup hook would install into `$out/$out`.
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "LINUX_FLAVOR" "nixos")
+    # Keep the soname of the bundled XRT libraries in sync with the xrt package
+    (lib.cmakeFeature "XRT_BUILD_NUMBER" (lib.versions.patch finalAttrs.version))
+  ];
+
+  meta = {
+    description = "AMD XDNA driver userspace plugin for XRT";
+    homepage = "https://github.com/amd/xdna-driver";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      GaetanLepage
+      JohnMolotov
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
new file mode 100644
index 000000000000..0411a18692b5
--- /dev/null
+++ b/pkgs/by-name/xr/xrt/package.nix
@@ -0,0 +1,179 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+
+  # nativeBuildInputs
+  cmake,
+  pkg-config,
+  gitMinimal,
+
+  # buildInputs
+  boost,
+  curl,
+  libdrm,
+  libsystemtap,
+  libuuid,
+  libxml2,
+  ncurses,
+  ocl-icd,
+  opencl-headers,
+  openssl,
+  protobuf,
+  rapidjson,
+  systemd,
+  yaml-cpp,
+
+  # nativeInstallCheckInputs
+  pkgConfigCheckHook,
+  versionCheckHook,
+
+  # passthru
+  callPackage,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrt";
+  # `xrt-amdxdna-plugin` tracks this version tag-for-tag, so both must be updated together
+  version = "2.21.75";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Xilinx";
+    repo = "XRT";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-sujiSRZuIelhvUew7yeCfApAmp/Pf2+F38KO9cxI2HE=";
+  };
+
+  patches = [
+    # Allow passing the distribution (LINUX_FLAVOR) instead of reading /etc/os-release
+    (fetchpatch2 {
+      name = "allow-overriding-linux-flavor.patch";
+      url = "https://github.com/Xilinx/XRT/commit/77d7a16ae16c5067a81b9a635e159d81052155f6.patch?full_index=1";
+      hash = "sha256-IuXV1l+FeIUT9ofPTmXrK4Cyd4TIfGjdVOGkluCOh5g=";
+    })
+  ];
+
+  # Build the aiebu tools as regular (non-static) binaries, like Debian and Fedora do
+  postPatch = ''
+    substituteInPlace src/runtime_src/core/common/CMakeLists.txt \
+      --replace-fail \
+        'set(AIEBU_UPSTREAM ''${XRT_UPSTREAM})' \
+        'set(AIEBU_UPSTREAM 1)'
+  ''
+  # A handful of install destinations are hardcoded to absolute FHS paths, which CMake then
+  # installs *below* the prefix (`$out/nix/store/...-xrt/etc/OpenCL`). Make them relative so
+  # that they land where they belong.
+  + ''
+    substituteInPlace src/CMake/icd.cmake \
+      --replace-fail \
+        '"/etc/OpenCL/vendors"' \
+        '"etc/OpenCL/vendors"'
+
+    substituteInPlace src/CMake/dkms.cmake src/CMake/version.cmake \
+      --replace-fail \
+        '"/usr/src/xrt-' \
+        '"src/xrt-'
+
+    substituteInPlace src/CMake/dkms-aws.cmake \
+      --replace-fail \
+        '"/usr/src/xrt-aws-' \
+        '"src/xrt-aws-'
+
+    substituteInPlace \
+        src/runtime_src/core/tools/xbflash2/CMakeLists.txt \
+        src/runtime_src/core/pcie/tools/xbflash.qspi/CMakeLists.txt \
+      --replace-fail \
+        '"/usr/local/bin"' \
+        '"bin"'
+  ''
+  # The emulation flow (which provides the `xrt_hwemu` target) is only built on x86_64, but the
+  # XDP hw-emulation profiling plugins depend on `xrt_hwemu` unconditionally on Linux, breaking
+  # CMake configuration on other platforms.
+  # Drop them, mirroring the emulation gating in core/pcie/CMakeLists.txt.
+  + lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+    substituteInPlace src/runtime_src/xdp/profile/plugin/CMakeLists.txt \
+      --replace-fail \
+        "add_subdirectory(device_offload/hw_emu)" \
+        ""
+
+    substituteInPlace src/runtime_src/xdp/profile/plugin/pl_deadlock/CMakeLists.txt \
+      --replace-fail \
+        "if (NOT WIN32)" \
+        'if (NOT WIN32 AND ''${CMAKE_SYSTEM_PROCESSOR} STREQUAL "x86_64")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gitMinimal
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    libdrm
+    libsystemtap
+    libuuid
+    libxml2
+    ncurses
+    ocl-icd
+    opencl-headers
+    openssl
+    protobuf
+    rapidjson
+    systemd
+    yaml-cpp
+  ];
+
+  cmakeDir = "../src";
+
+  cmakeFlags = [
+    # XRT derives its own install directories by appending CMAKE_INSTALL_*DIR to the prefix, so
+    # the absolute values set by the cmake setup hook would install everything into `$out/$out`.
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    # abseil (pulled in through protobuf) requires C++20, but XRT defaults to C++17
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "20")
+    (lib.cmakeFeature "LINUX_FLAVOR" "nixos")
+    (lib.cmakeBool "XRT_NATIVE_BUILD" true)
+    (lib.cmakeBool "XRT_SKIP_SUBMODULE_UPDATE" true)
+    # XRT_VERSION_PATCH is reset by `project(xrt)`, so it has to be passed as XRT_BUILD_NUMBER.
+    # Without it the libraries end up versioned 2.21.0 instead of 2.21.75.
+    (lib.cmakeFeature "XRT_BUILD_NUMBER" (lib.versions.patch finalAttrs.version))
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    pkgConfigCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/unwrapped/xrt-smi";
+  pkgConfigModules = [ "xrt" ];
+
+  passthru = {
+    # Bumping xrt on its own breaks xrt-amdxdna-plugin, which reuses this version as its source tag
+    skipBulkUpdate = true;
+
+    # XRT with AMD XDNA NPU support (Ryzen AI)
+    xdna = callPackage ./xdna.nix { xrt = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Xilinx Runtime for FPGA/ACAP devices";
+    homepage = "https://github.com/Xilinx/XRT";
+    changelog = "https://github.com/Xilinx/XRT/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      JohnMolotov
+    ];
+    platforms = lib.platforms.linux;
+    inherit (finalAttrs) pkgConfigModules;
+  };
+})
diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
new file mode 100644
index 000000000000..bcfb0019d7f3
--- /dev/null
+++ b/pkgs/by-name/xr/xrt/xdna.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  symlinkJoin,
+  xrt,
+  xrt-amdxdna-plugin,
+}:
+
+# Merge xrt (headers) with xrt-amdxdna-plugin (NPU-aware libs).
+# The plugin comes first so that its libs take precedence over the base xrt ones.
+symlinkJoin {
+  name = "xrt-amdxdna-${xrt.version}";
+
+  paths = [
+    xrt-amdxdna-plugin
+    xrt
+  ];
+
+  meta = {
+    description = "Xilinx Runtime with AMD XDNA NPU support for Ryzen AI";
+    homepage = "https://github.com/amd/xdna-driver";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      GaetanLepage
+      JohnMolotov
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
