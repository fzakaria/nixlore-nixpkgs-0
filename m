From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.antspyx: init at 0.6.3
Date: Tue, 13 Oct 2026 16:49:00 +0000
Message-ID: <573660.patch.913037aa7c5e@nixpkgs.nixlore.dev>
In-Reply-To: <573660@nixpkgs.nixlore.dev>
References: <573660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573660/commits/913037aa7c5efafc57e3ea3c2e0c3b2bd914f659
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Opus 5.5
---
 .../python-modules/antspyx/default.nix        | 109 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   4 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/development/python-modules/antspyx/default.nix

diff --git a/pkgs/development/python-modules/antspyx/default.nix b/pkgs/development/python-modules/antspyx/default.nix
new file mode 100644
index 000000000000..0ef16f04512d
--- /dev/null
+++ b/pkgs/development/python-modules/antspyx/default.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  cmake,
+  nanobind,
+  ninja,
+  packaging,
+  scikit-build-core,
+  # buildInputs
+  itk,
+  ants,
+  vtk,
+  # dependencies
+  matplotlib,
+  numpy,
+  pandas,
+  pillow,
+  pyyaml,
+  requests,
+  scikit-learn,
+  scipy,
+  statsmodels,
+  webcolors,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "antspyx";
+  version = "0.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ANTsX";
+    repo = "ANTsPy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DH/yPd644aExLPTR6QttwkGsEZuWstGfYdEK2ablwAg=";
+  };
+
+  # Tries to clone and build its own ITK and ANTs, so unvendor
+  # The ANTS version pinned in configure_ANTs.sh is currently slightly ahead of `ants.src`.
+  # Unvendoring removes support for transforming vector-valued images which will be resolved by the next release.
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail '"nanobind >=1.3.2,<2.6"' '"nanobind"'
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'execute_process(COMMAND bash ''${PROJECT_SOURCE_DIR}/scripts/configure_ITK.sh)' "" \
+      --replace-fail 'execute_process(COMMAND bash ''${PROJECT_SOURCE_DIR}/scripts/configure_ANTs.sh)' "" \
+      --replace-fail 'set(ITK_DIR "./itkbuild")' ""
+
+    mkdir src/antscore
+    for d in Examples Examples/include ImageRegistration ImageSegmentation Tensor Temporary Utilities; do
+      cp -r --no-preserve=mode ${ants.src}/$d/* src/antscore/
+    done
+    cp src/ANTsVersionConfig.h src/antscore/
+  '';
+
+  build-system = [
+    cmake
+    nanobind
+    ninja
+    scikit-build-core
+    packaging
+  ];
+
+  buildInputs = [
+    itk
+    # note VTK is not actually used by this package, but is still required at link time for some reason
+    # (likely due to the default ITK in Nixpkgs enabling ITKVTKGlue)
+    vtk
+  ];
+
+  dependencies = [
+    matplotlib
+    numpy
+    pandas
+    pillow
+    pyyaml
+    requests
+    statsmodels
+    scikit-learn
+    scipy
+    webcolors
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+    "scipy"
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  cmakeFlags = [ "-Dnanobind_DIR=${nanobind}/${python.sitePackages}/nanobind/cmake" ];
+
+  pythonImportsCheck = [
+    "ants"
+  ];
+
+  doCheck = false; # most tests try to download data
+
+  meta = {
+    description = "Fast medical imaging analysis library in Python with algorithms for registration, segmentation, and more";
+    homepage = "https://antspyx.readthedocs.io";
+    changelog = "https://github.com/ANTsX/ANTsPy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..0de89222d2f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1201,6 +1201,10 @@ self: super: with self; {
     inherit (pkgs) antlr4;
   };
 
+  antspyx = callPackage ../development/python-modules/antspyx {
+    inherit (pkgs) itk vtk;
+  };
+
   anyascii = callPackage ../development/python-modules/anyascii { };
 
   anybadge = callPackage ../development/python-modules/anybadge { };
