From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lfortran: init at 0.68.0
Date: Tue, 30 Sep 2025 07:37:08 +0000
Message-ID: <447407.patch.a615b04afebd@nixpkgs.nixlore.dev>
In-Reply-To: <447407@nixpkgs.nixlore.dev>
References: <447407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447407/commits/a615b04afebd3673693b6d1e7fa37d0be74a5ed2
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modern interactive LLVM-based Fortran compiler.

https://lfortran.org/

Co-authored-by: Philip Taron <philip.taron@gmail.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/lf/lfortran/package.nix          | 143 ++++++++++++++++++
 pkgs/by-name/lf/lfortran/setup-hook.sh        |   3 +
 .../lf/lfortran/tests/compile-and-run.nix     |  16 ++
 pkgs/by-name/lf/lfortran/tests/debug-info.nix |  18 +++
 pkgs/by-name/lf/lfortran/tests/fpm.nix        |  29 ++++
 .../lfortran/tests/integration-excluded.json  |  43 ++++++
 .../by-name/lf/lfortran/tests/integration.nix |  57 +++++++
 pkgs/by-name/lf/lfortran/tests/toml-f.nix     |  37 +++++
 8 files changed, 346 insertions(+)
 create mode 100644 pkgs/by-name/lf/lfortran/package.nix
 create mode 100644 pkgs/by-name/lf/lfortran/setup-hook.sh
 create mode 100644 pkgs/by-name/lf/lfortran/tests/compile-and-run.nix
 create mode 100644 pkgs/by-name/lf/lfortran/tests/debug-info.nix
 create mode 100644 pkgs/by-name/lf/lfortran/tests/fpm.nix
 create mode 100644 pkgs/by-name/lf/lfortran/tests/integration-excluded.json
 create mode 100644 pkgs/by-name/lf/lfortran/tests/integration.nix
 create mode 100644 pkgs/by-name/lf/lfortran/tests/toml-f.nix

diff --git a/pkgs/by-name/lf/lfortran/package.nix b/pkgs/by-name/lf/lfortran/package.nix
new file mode 100644
index 000000000000..1cf9397cfa15
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/package.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  llvmPackages,
+  pkg-config,
+  re2c,
+  bison,
+  zlib,
+  zstd,
+  pandoc,
+  ninja,
+  makeBinaryWrapper,
+  callPackage,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lfortran";
+  version = "0.68.0";
+
+  src = fetchFromGitHub {
+    owner = "lfortran";
+    repo = "lfortran";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hwHN/80plK72l3K+C4uI+q8gnu0OAnMLESU3HA4I8VQ=";
+  };
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+    re2c
+    bison
+    pandoc
+    ninja
+    makeBinaryWrapper
+  ];
+
+  nativeCheckInputs = [
+    python3.pkgs.tomli
+  ];
+
+  buildInputs = [
+    llvmPackages.llvm
+    llvmPackages.libunwind
+    zstd
+    zlib
+    # For the shebangs of the DWARF scripts that `lfortran -g` runs.
+    python3
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "LFORTRAN_BUILD_ALL" true)
+    (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0074" "NEW")
+    (lib.cmakeBool "WITH_ZLIB" true)
+    (lib.cmakeBool "USE_DYNAMIC_ZLIB" true)
+    (lib.cmakeBool "WITH_ZSTD" true)
+    (lib.cmakeBool "USE_DYNAMIC_ZSTD" true)
+    (lib.cmakeBool "WITH_LLVM" true)
+    (lib.cmakeBool "WITH_LSP" true)
+    (lib.cmakeBool "WITH_STACKTRACE" false)
+    (lib.cmakeBool "WITH_RUNTIME_STACKTRACE" true)
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "share/lfortran/lib")
+    # Since v0.68.0 CMake runs build0.sh via a POSIX shell found as an
+    # executable named `shell` (LFortran's cross-platform Pixi env). Instead of
+    # packaging that, reuse the build platform's bash via the same variable.
+    (lib.cmakeFeature "LFORTRAN_SHELL" stdenv.shell)
+  ];
+
+  postPatch = ''
+    patchShebangs build0.sh
+    substituteInPlace build0.sh \
+      --replace-fail "source ci/version.sh" "echo \"${finalAttrs.version}\" > version"
+  '';
+
+  preCheck = ''
+    export LFORTRAN_LINKER=cc
+  '';
+
+  doCheck = true;
+
+  # clang links executables; `-g` runs llvm-dwarfdump (and dsymutil on Darwin).
+  postInstall = ''
+    wrapProgram $out/bin/lfortran \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          llvmPackages.clang
+          llvmPackages.llvm
+        ]
+      }
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+
+      compile-and-run = callPackage ./tests/compile-and-run.nix {
+        lfortran = finalAttrs.finalPackage;
+      };
+
+      debug-info = callPackage ./tests/debug-info.nix {
+        lfortran = finalAttrs.finalPackage;
+      };
+
+      fpm = callPackage ./tests/fpm.nix {
+        lfortran = finalAttrs.finalPackage;
+      };
+
+      integration = callPackage ./tests/integration.nix {
+        lfortran = finalAttrs.finalPackage;
+      };
+
+      toml-f = callPackage ./tests/toml-f.nix {
+        lfortran = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    description = "Modern interactive LLVM-based Fortran compiler";
+    homepage = "https://lfortran.org/";
+    changelog = "https://github.com/lfortran/lfortran/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ taranarmo ];
+    mainProgram = "lfortran";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/lf/lfortran/setup-hook.sh b/pkgs/by-name/lf/lfortran/setup-hook.sh
new file mode 100644
index 000000000000..0b8f01c8fe5b
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/setup-hook.sh
@@ -0,0 +1,3 @@
+# Like gfortran's wrapper, advertise LFortran as the Fortran compiler so that
+# CMake and Autotools builds pick it up.
+export FC=lfortran
diff --git a/pkgs/by-name/lf/lfortran/tests/compile-and-run.nix b/pkgs/by-name/lf/lfortran/tests/compile-and-run.nix
new file mode 100644
index 000000000000..77e4630a60c8
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/tests/compile-and-run.nix
@@ -0,0 +1,16 @@
+{ runCommand, lfortran }:
+
+runCommand "${lfortran.pname}-test-compile"
+  {
+    nativeBuildInputs = [ lfortran ];
+  }
+  ''
+    cat << 'EOF' > hello.f90
+    program hello
+      print *, "Hello from LFortran!"
+    end program hello
+    EOF
+    lfortran hello.f90 -o hello
+    ./hello | grep -F "Hello from LFortran!"
+    touch $out
+  ''
diff --git a/pkgs/by-name/lf/lfortran/tests/debug-info.nix b/pkgs/by-name/lf/lfortran/tests/debug-info.nix
new file mode 100644
index 000000000000..aff1ddac2621
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/tests/debug-info.nix
@@ -0,0 +1,18 @@
+{ runCommand, lfortran }:
+
+# `lfortran -g` post-processes the executable with llvm-dwarfdump and Python
+# scripts, all of which must be found at runtime.
+runCommand "${lfortran.pname}-test-debug-info"
+  {
+    nativeBuildInputs = [ lfortran ];
+  }
+  ''
+    cat << 'EOF' > hello.f90
+    program hello
+      print *, "Hello from LFortran!"
+    end program hello
+    EOF
+    lfortran -g hello.f90 -o hello
+    ./hello | grep -F "Hello from LFortran!"
+    touch $out
+  ''
diff --git a/pkgs/by-name/lf/lfortran/tests/fpm.nix b/pkgs/by-name/lf/lfortran/tests/fpm.nix
new file mode 100644
index 000000000000..91f14ca9fdac
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/tests/fpm.nix
@@ -0,0 +1,29 @@
+{
+  runCommandCC,
+  lfortran,
+  fortran-fpm,
+}:
+
+# Compile the Fortran Package Manager (a single ~53k line source file) with
+# LFortran, then use that fpm to build, run and test a fresh project with
+# LFortran as its compiler. fpm runs `ar` itself, hence runCommandCC.
+runCommandCC "${lfortran.pname}-test-fpm"
+  {
+    nativeBuildInputs = [ lfortran ];
+  }
+  ''
+    # The same flags upstream uses for fpm in ci/test_third_party_codes.sh.
+    lfortran --cpp --realloc-lhs-arrays --use-loop-variable-after-loop \
+      ${fortran-fpm.src} -o fpm 2>/dev/null
+    ./fpm --version | grep -F "Version:     ${fortran-fpm.version}"
+
+    # fpm falls back to /etc/os-release, absent in the sandbox, when OSTYPE is
+    # unset; with an unknown OS it archives with the MSVC `lib` tool.
+    export OSTYPE HOME=$TMPDIR
+
+    ./fpm new proj
+    cd proj
+    ../fpm run --compiler lfortran | tee /dev/stderr | grep -F "Hello, proj!"
+    ../fpm test --compiler lfortran | tee /dev/stderr | grep -F "Put some tests in here!"
+    touch $out
+  ''
diff --git a/pkgs/by-name/lf/lfortran/tests/integration-excluded.json b/pkgs/by-name/lf/lfortran/tests/integration-excluded.json
new file mode 100644
index 000000000000..96dede8722c9
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/tests/integration-excluded.json
@@ -0,0 +1,43 @@
+{
+  "aarch64-linux": [
+    "bindc_iso_fb_01",
+    "bindc_iso_fb_05",
+    "gpu_metal_291",
+    "implicit_typing_13",
+    "intrinsics_04s",
+    "intrinsics_18c",
+    "intrinsics_212",
+    "intrinsics_264",
+    "intrinsics_265",
+    "intrinsics_266",
+    "intrinsics_295",
+    "intrinsics_367",
+    "intrinsics_380",
+    "intrinsics_381",
+    "intrinsics_49",
+    "modules_15",
+    "real128_arith_01",
+    "real128_arith_02",
+    "real128_arith_03",
+    "real128_arith_04",
+    "real128_arith_05",
+    "real128_arith_06",
+    "real128_arith_08",
+    "real128_arith_09",
+    "real128_arith_10",
+    "real128_arith_11",
+    "real128_arith_12",
+    "real128_compare_01",
+    "real128_intrinsic_math_01",
+    "real128_intrinsic_math_02",
+    "real128_intrinsic_math_03",
+    "real128_intrinsic_real_02",
+    "real128_intrinsic_sqrt_01",
+    "real128_literal_01",
+    "real128_literal_02",
+    "real_star_01",
+    "template_deferred_const_05",
+    "test_c_long_double",
+    "test_c_long_double_01"
+  ]
+}
diff --git a/pkgs/by-name/lf/lfortran/tests/integration.nix b/pkgs/by-name/lf/lfortran/tests/integration.nix
new file mode 100644
index 000000000000..1614ea6d99e9
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/tests/integration.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  python3,
+  lfortran,
+}:
+
+# Upstream's integration test suite: several thousand Fortran programs built
+# and run with the LLVM backend.
+stdenv.mkDerivation {
+  name = "${lfortran.pname}-test-integration";
+  inherit (lfortran) src;
+
+  __structuredAttrs = true;
+
+  # Tests known to fail per platform. Upstream CI doesn't cover aarch64-linux,
+  # where mostly real(16)/long double tests crash.
+  excludedTests = (lib.importJSON ./integration-excluded.json).${stdenv.hostPlatform.system} or [ ];
+
+  # Drop each excluded test's RUN() call, which may span several lines, so it
+  # is neither built nor run.
+  postPatch = ''
+    for test in "''${excludedTests[@]}"; do
+      grep -q "^RUN(NAME $test[ )]" integration_tests/CMakeLists.txt \
+        || { echo "excluded test $test not found" >&2; exit 1; }
+      sed -i "/^RUN(NAME $test[ )]/{:a;/)/!{N;ba;};d;}" integration_tests/CMakeLists.txt
+    done
+  '';
+
+  nativeBuildInputs = [
+    lfortran
+    cmake
+    ninja
+    python3
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    cd integration_tests
+    patchShebangs .
+    python run_tests.py -b llvm --ninja -j $NIX_BUILD_CORES \
+      --build-dir "$TMPDIR/build" --compiler-dir ${lfortran}/bin
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    touch $out
+  '';
+
+  requiredSystemFeatures = [ "big-parallel" ];
+}
diff --git a/pkgs/by-name/lf/lfortran/tests/toml-f.nix b/pkgs/by-name/lf/lfortran/tests/toml-f.nix
new file mode 100644
index 000000000000..b7156d0791b3
--- /dev/null
+++ b/pkgs/by-name/lf/lfortran/tests/toml-f.nix
@@ -0,0 +1,37 @@
+{
+  lfortran,
+  test-drive,
+  toml-f,
+}:
+
+# Build toml-f and its test-drive dependency with LFortran in place of
+# gfortran, and run toml-f's test suite. Meson doesn't know LFortran, so these
+# builds use CMake.
+let
+  withLFortran =
+    drv:
+    drv.overrideAttrs (old: {
+      pname = "${old.pname}-lfortran";
+      # Fortran 2003 reallocation on assignment is opt-in in LFortran.
+      env = old.env or { } // {
+        FFLAGS = "--realloc-lhs-arrays";
+      };
+    });
+
+  test-drive' = withLFortran (
+    test-drive.override {
+      gfortran = lfortran;
+      buildType = "cmake";
+    }
+  );
+in
+(withLFortran (
+  toml-f.override {
+    gfortran = lfortran;
+    buildType = "cmake";
+    test-drive = test-drive';
+  }
+)).overrideAttrs
+  {
+    doCheck = true;
+  }
