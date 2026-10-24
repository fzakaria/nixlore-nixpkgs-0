From: "svistoi" <svistoi@zohomailcloud.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pybind11_3_0: init at 3.0.4
Date: Sat, 24 Oct 2026 16:52:20 +0000
Message-ID: <578385.patch.f25c54d2f276@nixpkgs.nixlore.dev>
In-Reply-To: <578385@nixpkgs.nixlore.dev>
References: <578385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578385/commits/f25c54d2f276a8202d387c821681daa8b8d9cb51
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybind11/3_0.nix           | 121 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 123 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybind11/3_0.nix

diff --git a/pkgs/development/python-modules/pybind11/3_0.nix b/pkgs/development/python-modules/pybind11/3_0.nix
new file mode 100644
index 000000000000..7e09806ce552
--- /dev/null
+++ b/pkgs/development/python-modules/pybind11/3_0.nix
@@ -0,0 +1,121 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  scikit-build-core,
+  boost,
+  eigen,
+  python,
+  catch2,
+  numpy,
+  pytest,
+  makeSetupHook,
+  # Build tests to verify cross-compilation works, but only when CPU bit
+  # depth matches (otherwise Python headers cause LONG_BIT mismatch errors)
+  buildTests ? stdenv.hostPlatform.parsed.cpu.bits == stdenv.buildPlatform.parsed.cpu.bits,
+}:
+let
+  setupHook = makeSetupHook {
+    name = "pybind11-setup-hook";
+    substitutions = {
+      pythonInterpreter = python.pythonOnBuildForHost.interpreter;
+      pythonIncludeDir = "${python}/include/${python.libPrefix}";
+      pythonSitePackages = "${python}/${python.sitePackages}";
+    };
+    meta.license = lib.licenses.mit;
+  } ./setup-hook.sh;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "pybind11";
+  version = "3.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QZKnIOopEDsiRFkc1qQ+DaDHoTNuEEgQVeiAL0sQqak=";
+  };
+
+  build-system = [
+    cmake
+    ninja
+    finalAttrs.passthru.scikit-build-core-no-tests
+  ];
+
+  buildInputs = lib.optionals buildTests [
+    catch2
+    boost
+    eigen
+  ];
+
+  propagatedNativeBuildInputs = [ setupHook ];
+
+  nativeCheckInputs = [
+    numpy
+    pytest
+  ];
+
+  pypaBuildFlags = [
+    # Keep the build directory around to run the tests.
+    "-Cbuild-dir=build"
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" buildTests)
+
+    # Override the `PYBIND11_NOPYTHON = true` in `pyproject.toml`. This
+    # is required to build the tests.
+    (lib.cmakeBool "PYBIND11_NOPYTHON" (!buildTests))
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  ninjaFlags = [
+    "-C"
+    "build"
+  ];
+
+  checkTarget = "check";
+
+  checkPhase = "ninjaCheckPhase";
+
+  # Make the headers and CMake/pkg-config files inside the wheel
+  # discoverable. This simulates the effect of the `pybind11[global]`
+  # installation but works better for our build.
+  postInstall = ''
+    ln -s $out/${python.sitePackages}/pybind11/{include,share} $out/
+  '';
+
+  passthru = {
+    # scikit-build-core's tests depend upon pybind11, and hence introduce
+    # infinite recursion. To avoid this, we define here a scikit-build-core
+    # derivation that doesn't depend on pybind11, and use it for pybind11's
+    # build-system.
+    scikit-build-core-no-tests = scikit-build-core.overridePythonAttrs {
+      doCheck = false;
+    };
+  };
+
+  hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
+
+  meta = {
+    homepage = "https://github.com/pybind/pybind11";
+    changelog = "https://github.com/pybind/pybind11/blob/${finalAttrs.src.tag}/docs/changelog.md";
+    description = "Seamless operability between C++11 and Python";
+    mainProgram = "pybind11-config";
+    longDescription = ''
+      Pybind11 is a lightweight header-only library that exposes
+      C++ types in Python and vice versa, mainly to create Python
+      bindings of existing C++ code.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      yuriaisaka
+      dotlambda
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9acd77c6593a..bdb7c6c29c97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14655,6 +14655,8 @@ self: super: with self; {
 
   pybind11-stubgen = callPackage ../development/python-modules/pybind11-stubgen { };
 
+  pybind11_3_0 = callPackage ../development/python-modules/pybind11/3_0.nix { };
+
   pybindgen = callPackage ../development/python-modules/pybindgen { };
 
   pyblackbird = callPackage ../development/python-modules/pyblackbird { };
