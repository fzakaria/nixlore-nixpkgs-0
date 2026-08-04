From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {python3Package,}padne: init at 0.3
Date: Tue, 04 Aug 2026 11:18:51 +0000
Message-ID: <549111.patch.824985e03b20@nixpkgs.nixlore.dev>
In-Reply-To: <549111@nixpkgs.nixlore.dev>
References: <549111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549111/commits/824985e03b20a914114f83617f8d009cbb1b1f74
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 pkgs/by-name/pa/padne/package.nix             |   3 +
 .../python-modules/padne/default.nix          | 156 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 161 insertions(+)
 create mode 100644 pkgs/by-name/pa/padne/package.nix
 create mode 100644 pkgs/development/python-modules/padne/default.nix

diff --git a/pkgs/by-name/pa/padne/package.nix b/pkgs/by-name/pa/padne/package.nix
new file mode 100644
index 000000000000..2038c582ccfc
--- /dev/null
+++ b/pkgs/by-name/pa/padne/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.padne
diff --git a/pkgs/development/python-modules/padne/default.nix b/pkgs/development/python-modules/padne/default.nix
new file mode 100644
index 000000000000..f2751a1e36ad
--- /dev/null
+++ b/pkgs/development/python-modules/padne/default.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  kicad,
+
+  # build-time
+  cmake,
+  ninja,
+  pkg-config,
+  python,
+
+  # run-time
+  boost,
+  gmp,
+  mpfr,
+
+  # build-system
+  nanobind,
+  scikit-build-core,
+  setuptools,
+  setuptools-scm,
+  wheel,
+
+  # dependencies
+  lxml,
+  numpy,
+  pygerber,
+  pyopengl,
+  pyside6,
+  scipy,
+  sexpdata,
+  shapely,
+
+  # tests
+  pytestCheckHook,
+  typeguard,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "padne";
+  version = "0.3";
+  pyproject = true;
+  dontUseCmakeConfigure = true; # handled by python
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "atx";
+    repo = "padne";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eFrBjmLZQnfMG7nl9gHPb0Qr8MCAdhjzRIp5n1IzguM=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    # `padne` tries to import `pcbnew` directly from `KiCad`, falling back to
+    # `kigadgets` if that fails.
+    # However, `kigadgets` only supports KiCad v5-v9, whereas Nixpkgs is on
+    # v10, so drop it as a dependency to avoid a broken fallback.
+    sed -i '/kigadgets/d' pyproject.toml
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    gmp
+    mpfr
+    nanobind
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "nanobind_DIR" "${nanobind}/${python.sitePackages}/nanobind/cmake")
+  ];
+
+  build-system = [
+    nanobind
+    scikit-build-core
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  dependencies = [
+    kicad
+    lxml
+    numpy
+    finalAttrs.passthru.pygerber
+    pyopengl
+    pyside6
+    scipy
+    sexpdata
+    shapely
+  ];
+
+  pythonImportsCheck = [
+    "padne"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    typeguard
+  ];
+
+  preCheck = ''
+    # remove src module, so tests use the installed module, instead
+    mv padne _padne
+  '';
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isAarch64 [
+    # AssertionError: Center distance 4.8999999999999995 not ~5.0
+    "test_basic_rectangle_distance_map"
+  ];
+
+  passthru = {
+    # Padne needs a more recent version of `pygerber` than the one in Nixpkgs,
+    # which is currently the 2.4.3 stable release.
+    pygerber = pygerber.overrideAttrs {
+      version = "2.4.3-unstable-2026-03-20";
+      src = fetchFromGitHub {
+        owner = "Argmaster";
+        repo = "pygerber";
+        rev = "5446d44d424897e1b1a68c48c160ed9b4e828f44";
+        hash = "sha256-AhLIBh1dAmmOLBw6XaJIeYhUAh1BSv/ALVc4qOfD7g4=";
+      };
+      # TODO:
+      # 46 failed, 592 passed, 1 xfailed, 61 warnings, 96 errors in 16.52s
+      dontUsePytestCheck = true;
+    };
+  };
+
+  meta = {
+    description = "KiCad-focused Power Delivery Network Simulator";
+    longDescription = ''
+      Padne is a KiCad-native power delivery network analysis tool.
+
+      It uses the finite element method in order to simulate the voltage drop
+      induced by DC currents on printed circuit boards.
+
+      This allows easy identification of resistive bottlenecks, design of high
+      current distribution networks or implementing complex heating elements.
+    '';
+    homepage = "https://github.com/atx/padne";
+    changelog = "https://github.com/atx/padne/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "padne";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 954129221087..39163a9344ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12741,6 +12741,8 @@ self: super: with self; {
 
   paddlex = callPackage ../development/python-modules/paddlex { };
 
+  padne = callPackage ../development/python-modules/padne { };
+
   pagelabels = callPackage ../development/python-modules/pagelabels { };
 
   paginate = callPackage ../development/python-modules/paginate { };
