From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] xrt: init at 2.21.75
Date: Sat, 24 Oct 2026 20:31:51 +0000
Message-ID: <578489.patch.51a084b22988@nixpkgs.nixlore.dev>
In-Reply-To: <578489@nixpkgs.nixlore.dev>
References: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489/commits/51a084b22988e4884d89de7636336f1eab1a032f
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrt/package.nix | 140 +++++++++++++++++++++++++++++++
 pkgs/by-name/xr/xrt/xdna.nix    | 143 ++++++++++++++++++++++++++++++++
 2 files changed, 283 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrt/package.nix
 create mode 100644 pkgs/by-name/xr/xrt/xdna.nix

diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
new file mode 100644
index 000000000000..2ee7b14a332f
--- /dev/null
+++ b/pkgs/by-name/xr/xrt/package.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  cmake,
+  pkg-config,
+  gitMinimal,
+  curl,
+  boost,
+  libdrm,
+  systemd,
+  ocl-icd,
+  opencl-headers,
+  libuuid,
+  libxml2,
+  ncurses,
+  yaml-cpp,
+  openssl,
+  rapidjson,
+  protobuf,
+  libsystemtap,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrt";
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
+  postPatch =
+    # Disable static aiebu utilities which require static glibc
+    ''
+      substituteInPlace src/runtime_src/core/common/aiebu/src/cpp/utils/CMakeLists.txt \
+        --replace-fail "add_subdirectory(asm)" "" \
+        --replace-fail "add_subdirectory(dump)" ""
+    ''
+    # Disable aiebu tests that reference the disabled utilities
+    + ''
+      substituteInPlace src/runtime_src/core/common/aiebu/CMakeLists.txt \
+        --replace-fail "add_subdirectory(test)" ""
+    ''
+    # The emulation flow (which provides the `xrt_hwemu` target) is only built on x86_64, but the
+    # XDP hw-emulation profiling plugins depend on `xrt_hwemu` unconditionally on Linux, breaking
+    # CMake configuration on other platforms.
+    # Drop them, mirroring the emulation gating in core/pcie/CMakeLists.txt.
+    + lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+      substituteInPlace src/runtime_src/xdp/profile/plugin/CMakeLists.txt \
+        --replace-fail \
+          "add_subdirectory(device_offload/hw_emu)" \
+          ""
+
+      substituteInPlace src/runtime_src/xdp/profile/plugin/pl_deadlock/CMakeLists.txt \
+        --replace-fail \
+          "if (NOT WIN32)" \
+          'if (NOT WIN32 AND ''${CMAKE_SYSTEM_PROCESSOR} STREQUAL "x86_64")'
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gitMinimal
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    libdrm
+    systemd
+    ocl-icd
+    opencl-headers
+    libuuid
+    libxml2
+    ncurses
+    yaml-cpp
+    openssl
+    rapidjson
+    protobuf
+    libsystemtap
+  ];
+
+  cmakeDir = "../src";
+
+  env.LDFLAGS = "-Wl,--copy-dt-needed-entries";
+
+  cmakeFlags = [
+    (lib.cmakeBool "XRT_NATIVE_BUILD" true)
+    (lib.cmakeBool "XRT_SKIP_SUBMODULE_UPDATE" true)
+  ];
+
+  # Fix hardcoded paths for installation
+  preInstall = ''
+    find . -name cmake_install.cmake -exec sed -i \
+      -e 's|/usr/src|'"$out"'/src|g' \
+      -e 's|/usr/local/bin|'"$out"'/bin|g' \
+      -e 's|/usr/local/lib|'"$out"'/lib|g' \
+      -e 's|/usr/local|'"$out"'|g' \
+      -e 's|/usr/lib|'"$out"'/lib|g' \
+      -e 's|/usr/bin|'"$out"'/bin|g' \
+      -e 's|/etc/OpenCL|'"$out"'/etc/OpenCL|g' \
+      -e 's|/etc/|'"$out"'/etc/|g' \
+      {} \;
+  '';
+
+  postInstall =
+    # Fix double slash in pkgconfig files
+    ''
+      find $out -name "*.pc" -exec sed -i 's|//nix|/nix|g' {} \;
+    ''
+    # Fix nested installation paths
+    # XRT cmake installs to $out/$out/... so we need to flatten
+    + ''
+      if [ -d "$out$out" ]; then
+        cp -rn "$out$out"/* "$out/" || true
+        rm -rf "$out/nix"
+      fi
+    '';
+
+  passthru = {
+    # XRT with AMD XDNA NPU support (Ryzen AI)
+    xdna = callPackage ./xdna.nix { xrt = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Xilinx Runtime for FPGA/ACAP devices";
+    homepage = "https://github.com/Xilinx/XRT";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ JohnMolotov ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
new file mode 100644
index 000000000000..197aa55c7ce2
--- /dev/null
+++ b/pkgs/by-name/xr/xrt/xdna.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  symlinkJoin,
+  cmake,
+  pkg-config,
+  git,
+  python3,
+  gawk,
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
+let
+  # Build the NPU-aware plugin
+  xrt-amdxdna-plugin = stdenv.mkDerivation {
+    pname = "xrt-amdxdna-plugin";
+    version = xrt.version;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchFromGitHub {
+      owner = "amd";
+      repo = "xdna-driver";
+      tag = xrt.version;
+      fetchSubmodules = true;
+      hash = "sha256-bBiI42bwap6O59MQdIylX7uz+fLUF75RTyNWTJfAFds=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      git
+      python3
+      gawk
+    ];
+
+    buildInputs = [
+      xrt
+      boost
+      libdrm
+      libuuid
+      libelf
+      ocl-icd
+      opencl-headers
+      ncurses
+      libxml2
+      yaml-cpp
+      openssl
+      rapidjson
+      protobuf
+      systemd
+      libsystemtap
+    ];
+
+    env.LDFLAGS = "-Wl,--copy-dt-needed-entries";
+
+    # Create fake os-release for build scripts
+    preConfigure = ''
+      mkdir -p $TMPDIR/etc
+      echo 'ID=nixos' > $TMPDIR/etc/os-release
+      export NIX_REDIRECTS=/etc/os-release=$TMPDIR/etc/os-release
+    '';
+
+    cmakeFlags = [
+      (lib.cmakeBool "SKIP_KMOD" true)
+    ];
+
+    # Fix hardcoded /bins path
+    preInstall = ''
+      find . -name cmake_install.cmake -exec sed -i \
+        -e 's|/bins/|'"$out"'/bins/|g' \
+        {} \;
+    '';
+
+    # Flatten nested paths from bins/
+    postInstall = ''
+      if [ -d "$out/bins$out" ]; then
+        cp -rn "$out/bins$out"/* "$out/" || true
+        rm -rf "$out/bins"
+      fi
+      # Flatten nested paths from $out$out
+      if [ -d "$out$out" ]; then
+        cp -rn "$out$out"/* "$out/" || true
+        rm -rf "$out/nix"
+      fi
+      # Also check for opt/xilinx
+      if [ -d "$out/opt/xilinx/xrt/lib" ]; then
+        cp -r $out/opt/xilinx/xrt/lib/* $out/lib/ || true
+      fi
+    '';
+
+    meta = {
+      description = "AMD XDNA driver userspace plugin for XRT";
+      homepage = "https://github.com/amd/xdna-driver";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        GaetanLepage
+        JohnMolotov
+      ];
+      platforms = lib.platforms.linux;
+    };
+  };
+in
+# Merge xrt (headers) with xrt-amdxdna-plugin (NPU-aware libs)
+# Plugin comes first so its libs override base xrt
+symlinkJoin {
+  name = "xrt-amdxdna-${xrt.version}";
+  paths = [
+    xrt-amdxdna-plugin
+    xrt
+  ];
+
+  passthru = {
+    plugin = xrt-amdxdna-plugin;
+  };
+
+  meta = {
+    description = "Xilinx Runtime with AMD XDNA NPU support for Ryzen AI";
+    homepage = "https://github.com/amd/xdna-driver";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      JohnMolotov
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
