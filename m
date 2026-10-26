From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.hoomd-blue: 6.0.0 -> 7.2.1; python3Packages.hoomd-blue: add optional MPI support
Date: Mon, 26 Oct 2026 01:49:01 +0000
Message-ID: <579046.patch.dd57bc5a6cf3@nixpkgs.nixlore.dev>
In-Reply-To: <579046@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046/commits/dd57bc5a6cf3e09eea520cc8df1608277181f128
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/glotzerlab/hoomd-blue/releases/tag/v7.2.1
* diff: https://github.com/glotzerlab/hoomd-blue/compare/v6.0.0...v7.2.1
* add configurable build option for multi-processor/-gpu support via MPI
* have to use `gcc14`, otherwise won't compile on `*-linux` platforms
  (matches upstream CI - https://github.com/glotzerlab/hoomd-blue/blob/b406e2cdc38f0c166d17d96c3b4077bd81a486e2/.github/workflows/test.yaml#L53-L56)
* add support to _run_ the upstream test suite as part of CI. They were built
  but never executed
* move test dependencies to nativeCheckInputs; add `gsd`, `h5py` as
  additional test deps as indicated by upstream (https://github.com/glotzerlab/hoomd-blue/blob/v7.2.0/sphinx-doc/testing.rst#requirements)
* simplify cmakeFlags
    https://github.com/NixOS/nixpkgs/pull/579046/changes#r4389685374

Supersedes: #488269
---
 .../python-modules/hoomd-blue/default.nix     | 91 ++++++++++++-------
 1 file changed, 60 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index 056d326d93c3..ef32c771cac4 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -1,70 +1,99 @@
 {
   lib,
+  fetchFromGitHub,
   buildPythonPackage,
+  pytestCheckHook,
+
   cmake,
+  gcc14,
+  python,
   eigen,
-  fetchFromGitHub,
   mpi,
-  pkgconfig,
-  python,
-  # true or false to enable/disable; null to use upstream defaults
-  withHpmc ? null,
-  withMd ? null,
-  withMetal ? null,
-  withMpcd ? null,
-}:
+  cereal,
+  numpy,
+  pybind11,
+  rowan,
+  gsd,
+  h5py,
+  mpi4py,
+  sybil,
 
-let
-  optionalCmakeBool = name: value: lib.optionals (value != null) [ (lib.cmakeBool name value) ];
-in
-buildPythonPackage rec {
-  version = "6.0.0";
+  # https://github.com/glotzerlab/hoomd-blue/blob/v7.2.0/BUILDING.rst#configure
+  withHpmc ? true,
+  withMd ? true,
+  withMetal ? true,
+  withMpcd ? true,
+  withMpi ? false,
+}:
+buildPythonPackage (finalAttrs: {
+  version = "7.2.1";
   pname = "hoomd-blue";
-  pyproject = false; # Built with cmake
+  pyproject = false; # build with cmake
 
   src = fetchFromGitHub {
     owner = "glotzerlab";
     repo = "hoomd-blue";
-    tag = "v${version}";
-    hash = "sha256-dmDBAJU6FxMQXuMO+nE1yzOY1m6/x43eH3USBQNVu8A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nRANjVcKyttXzofEJWpriCaI1MN2XIns5bVcrQ2jOC0=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     cmake
-    pkgconfig
+    gcc14
+  ]
+  ++ lib.optionals withMpi [
+    mpi
   ];
+
   buildInputs = [
     eigen
-    mpi
+    cereal
+  ]
+  ++ lib.optionals withMpi [
+    cereal
   ];
 
-  dependencies = with python.pkgs; [
+  dependencies = [
     numpy
-    mpi4py
     pybind11
   ];
 
   dontAddPrefix = true;
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTING" doCheck)
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/${python.sitePackages}")
+
+    (lib.cmakeBool "BUILD_MD" withMd)
+    (lib.cmakeBool "BUILD_HPMC" withHpmc)
+    (lib.cmakeBool "BUILD_METAL" withMetal)
+    (lib.cmakeBool "BUILD_MPCD" withMpcd)
+
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+
+    (lib.cmakeBool "ENABLE_MPI" withMpi)
   ]
-  ++ optionalCmakeBool "BUILD_MD" withMd
-  ++ optionalCmakeBool "BUILD_HPMC" withHpmc
-  ++ optionalCmakeBool "BUILD_METAL" withMetal
-  ++ optionalCmakeBool "BUILD_MPCD" withMpcd;
+  ++ (lib.optional withMpi (lib.cmakeFeature "MPI_HOME" "${lib.getDev mpi}"));
 
-  # Tests are performed as part of the installPhase when -DBUILD_TESTING=TRUE,
-  # not the checkPhase or installCheckPhase.
-  # But leave doCheck here so people can override it as they may expect.
   doCheck = true;
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    gsd
+    h5py
+    rowan
+    sybil
+  ]
+  ++ lib.optionals withMpi [
+    mpi4py
+  ];
+
+  pytestFlags = [ "hoomd" ];
+
   meta = {
     homepage = "https://glotzerlab.engin.umich.edu/software/";
     description = "HOOMD-blue is a general-purpose particle simulation toolkit";
-    changelog = "https://github.com/glotzerlab/hoomd-blue/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/glotzerlab/hoomd-blue/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
