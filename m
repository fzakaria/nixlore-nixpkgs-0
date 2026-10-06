From: "Sergey Bronnikov" <estetus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/esbmc: init
Date: Tue, 06 Oct 2026 11:39:33 +0000
Message-ID: <570846.patch.c121ba31929c@nixpkgs.nixlore.dev>
In-Reply-To: <570846@nixpkgs.nixlore.dev>
References: <570846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570846/commits/c121ba31929cec2c78dbb2e72c811c826bc8f4ca
X-GitHub-Login: ligurio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ESBMC is an SMT-based context-bounded model checker for C/C++.

The build system defaults to downloading LLVM/Z3/solvers/libs over
the network, which the sandbox forbids, so the system packages are
used instead (DOWNLOAD_DEPENDENCIES is off). The 32-bit libc
operational models need i686 glibc headers that aren't available
here, so only the 64-bit models are bundled. Tests and regressions
are not built.

Two workarounds are needed for the Nix build:

- c2goto compiles the bundled libc models at build time and needs
  the target C library headers; glibc is exposed through a sysroot
  with a conventional usr/include layout so Clang finds it
  (C2GOTO_SYSROOT).
- With nixpkgs' shared Clang the resource-dir probe can't locate
  the builtin headers, and Options.cmake resets
  OVERRIDE_CLANG_HEADER_DIR, so the path is baked into the CMake
  module in postPatch.

Co-assisted-by: DeepSeek
---
 pkgs/by-name/es/esbmc/package.nix | 115 ++++++++++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/es/esbmc/package.nix

diff --git a/pkgs/by-name/es/esbmc/package.nix b/pkgs/by-name/es/esbmc/package.nix
new file mode 100644
index 000000000000..d174f62f1180
--- /dev/null
+++ b/pkgs/by-name/es/esbmc/package.nix
@@ -0,0 +1,115 @@
+# https://github.com/esbmc/esbmc
+
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  bison,
+  flex,
+  pkg-config,
+  python3,
+  boost,
+  fmt,
+  nlohmann_json,
+  yaml-cpp,
+  immer,
+  z3,
+  llvmPackages_21,
+  zlib,
+  zstd,
+  libxml2,
+  curl,
+  glibc,
+  runCommand,
+  nix-update-script,
+}:
+
+let
+  llvm = llvmPackages_21;
+  clangMajor = lib.versions.major llvm.release_version;
+
+  # c2goto compiles the bundled libc operational models at build time and needs
+  # the target C library headers. Expose the Nix glibc with a conventional
+  # usr/include layout so Clang's <sysroot>/usr/include lookup finds them.
+  c2gotoSysroot = runCommand "esbmc-c2goto-sysroot" { } ''
+    mkdir -p $out/usr
+    ln -s ${glibc.dev}/include $out/usr/include
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "esbmc";
+  version = "8.5";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "esbmc";
+    repo = "esbmc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Xessx0NWXbYgzL+xOH4qooF6Ub7nayRNwaJ0ZuxkVfc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    bison
+    flex
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    boost
+    fmt
+    nlohmann_json
+    yaml-cpp
+    immer
+    z3
+    llvm.llvm
+    llvm.clang-unwrapped
+    zlib
+    zstd
+    libxml2
+    curl
+  ];
+
+  # With nixpkgs' shared Clang the resource-dir probe joins an absolute
+  # CLANG_RESOURCE_DIR onto CLANG_INSTALL_PREFIX/bin and cannot find the
+  # builtin headers. Options.cmake hard-resets OVERRIDE_CLANG_HEADER_DIR, so
+  # the path has to be baked into the CMake module rather than passed on the
+  # command line.
+  postPatch = ''
+    substituteInPlace scripts/cmake/Options.cmake \
+      --replace-fail 'set(OVERRIDE_CLANG_HEADER_DIR "")' \
+                     'set(OVERRIDE_CLANG_HEADER_DIR "${llvm.clang-unwrapped.lib}/lib/clang/${clangMajor}/include")'
+  '';
+
+  # The build system defaults to fetching LLVM/Z3/solvers/libs over the
+  # network (DOWNLOAD_DEPENDENCIES), which the sandbox forbids; use the
+  # system packages instead. 32-bit libc models need i686 glibc headers that
+  # are not present here, so only the 64-bit models are bundled. Tests and
+  # regressions are not built.
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "ENABLE_BUNDLE_LIBC_32BIT" false)
+    (lib.cmakeFeature "LLVM_DIR" "${llvm.llvm.dev}/lib/cmake/llvm")
+    (lib.cmakeFeature "Clang_DIR" "${llvm.clang-unwrapped.dev}/lib/cmake/clang")
+    (lib.cmakeFeature "Z3_DIR" "${z3}")
+    (lib.cmakeFeature "Python_EXECUTABLE" "${python3}/bin/python3")
+    (lib.cmakeFeature "C2GOTO_SYSROOT" "${c2gotoSysroot}")
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Efficient SMT-based context-bounded model checker";
+    homepage = "https://github.com/esbmc/esbmc";
+    changelog = "https://github.com/esbmc/esbmc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "esbmc";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ligurio ];
+  };
+})
