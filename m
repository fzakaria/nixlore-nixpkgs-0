From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymeshlab: move to python modules
Date: Fri, 07 Nov 2025 03:19:00 +0000
Message-ID: <459346.patch.f20e6ac2666e@nixpkgs.nixlore.dev>
In-Reply-To: <459346@nixpkgs.nixlore.dev>
References: <459346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459346/commits/f20e6ac2666e78da06e2b7aa7dcec312d9c6c14e
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guilhem Saurel <guilhem.saurel@laas.fr>
---
 .../graphics/pymeshlab/default.nix            | 103 -----------------
 .../python-modules/pymeshlab/default.nix      | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 107 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/applications/graphics/pymeshlab/default.nix
 create mode 100644 pkgs/development/python-modules/pymeshlab/default.nix

diff --git a/pkgs/applications/graphics/pymeshlab/default.nix b/pkgs/applications/graphics/pymeshlab/default.nix
deleted file mode 100644
index ec6edb230aff..000000000000
--- a/pkgs/applications/graphics/pymeshlab/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-
-  # nativeBuildInputs
-  cmake,
-  python3Packages,
-
-  # propagatedBuildInputs
-  meshlab,
-
-  # buildInputs
-  libsForQt5,
-  llvmPackages,
-  glew,
-  vcg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pymeshlab";
-  version = "2025.7";
-
-  src = fetchFromGitHub {
-    owner = "cnr-isti-vclab";
-    repo = "pymeshlab";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-LCR2/AyX9uVX4xhZareUL6YlpUsCFiGDMBB5nFp+H6k=";
-  };
-
-  patches = [
-    # CMake: allow use of system-provided meshlab & pybind11
-    # ref. https://github.com/cnr-isti-vclab/PyMeshLab/pull/445
-    # merged upstream
-    (fetchpatch {
-      url = "https://github.com/cnr-isti-vclab/PyMeshLab/commit/b363caae4362746b3f9e9326fe7b72a2ec7824d9.patch";
-      hash = "sha256-euKfOx/T0qdeMx79dpEalzmdWsr4nbDFJfKdksvULBw=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    python3Packages.pybind11
-  ];
-
-  nativeCheckInputs = [
-    python3Packages.pythonImportsCheckHook
-  ];
-
-  propagatedBuildInputs = [
-    meshlab
-    python3Packages.numpy
-  ];
-
-  buildInputs = [
-    glew
-    libsForQt5.qtbase
-    vcg
-  ]
-  ++ lib.optionals stdenv.cc.isClang [
-    llvmPackages.openmp
-  ];
-
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/${python3Packages.python.sitePackages}/pymeshlab"
-  ];
-
-  # Get io & filter plugins from meshlab, to avoild render, decorate & edit ones
-  postInstall =
-    let
-      plugins =
-        if stdenv.hostPlatform.isDarwin then
-          "Applications/meshlab.app/Contents/PlugIns"
-        else
-          "lib/meshlab/plugins";
-      pyPlugins = if stdenv.hostPlatform.isDarwin then "PlugIns" else "lib/plugins";
-    in
-    ''
-      install -D -t $out/${python3Packages.python.sitePackages}/pymeshlab/${pyPlugins} \
-        ${meshlab}/${plugins}/libio_* \
-        ${meshlab}/${plugins}/libfilter_*
-    '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf \
-      --add-needed ${meshlab}/lib/meshlab/libmeshlab-common.so \
-      $out/${python3Packages.python.sitePackages}/pymeshlab/pmeshlab.*.so
-  '';
-
-  pythonImportsCheck = [ "pymeshlab" ];
-
-  meta = {
-    description = "Open source mesh processing python library";
-    homepage = "https://github.com/cnr-isti-vclab/PyMeshLab";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ nim65s ];
-    platforms = with lib.platforms; linux ++ darwin;
-  };
-})
diff --git a/pkgs/development/python-modules/pymeshlab/default.nix b/pkgs/development/python-modules/pymeshlab/default.nix
new file mode 100644
index 000000000000..a95ebb42bf3e
--- /dev/null
+++ b/pkgs/development/python-modules/pymeshlab/default.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  buildPythonPackage,
+  python,
+
+  # nativeBuildInputs
+  cmake,
+  pybind11,
+
+  # propagatedBuildInputs
+  meshlab,
+  numpy,
+
+  # buildInputs
+  libsForQt5,
+  llvmPackages,
+  glew,
+  vcg,
+}:
+
+let
+  version = "2025.7";
+in
+buildPythonPackage {
+  inherit version;
+  pname = "pymeshlab";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "cnr-isti-vclab";
+    repo = "pymeshlab";
+    tag = "v${version}";
+    hash = "sha256-LCR2/AyX9uVX4xhZareUL6YlpUsCFiGDMBB5nFp+H6k=";
+  };
+
+  patches = [
+    # CMake: allow use of system-provided meshlab & pybind11
+    # ref. https://github.com/cnr-isti-vclab/PyMeshLab/pull/445
+    # merged upstream
+    (fetchpatch {
+      url = "https://github.com/cnr-isti-vclab/PyMeshLab/commit/b363caae4362746b3f9e9326fe7b72a2ec7824d9.patch";
+      hash = "sha256-euKfOx/T0qdeMx79dpEalzmdWsr4nbDFJfKdksvULBw=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pybind11
+  ];
+
+  propagatedBuildInputs = [
+    meshlab
+    numpy
+  ];
+
+  buildInputs = [
+    glew
+    libsForQt5.qtbase
+    vcg
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/${python.sitePackages}/pymeshlab"
+  ];
+
+  # Get io & filter plugins from meshlab, to avoild render, decorate & edit ones
+  postInstall =
+    let
+      plugins =
+        if stdenv.hostPlatform.isDarwin then
+          "Applications/meshlab.app/Contents/PlugIns"
+        else
+          "lib/meshlab/plugins";
+      pyPlugins = if stdenv.hostPlatform.isDarwin then "PlugIns" else "lib/plugins";
+    in
+    ''
+      install -D -t $out/${python.sitePackages}/pymeshlab/${pyPlugins} \
+        ${meshlab}/${plugins}/libio_* \
+        ${meshlab}/${plugins}/libfilter_*
+    '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf \
+      --add-needed ${meshlab}/lib/meshlab/libmeshlab-common.so \
+      $out/${python.sitePackages}/pymeshlab/pmeshlab.*.so
+  '';
+
+  pythonImportsCheck = [ "pymeshlab" ];
+
+  meta = {
+    description = "Open source mesh processing python library";
+    homepage = "https://github.com/cnr-isti-vclab/PyMeshLab";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41d43ab07135..f552855345f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13619,7 +13619,7 @@ self: super: with self; {
 
   pyment = callPackage ../development/python-modules/pyment { };
 
-  pymeshlab = toPythonModule (pkgs.libsForQt5.callPackage ../applications/graphics/pymeshlab { });
+  pymeshlab = callPackage ../development/python-modules/pymeshlab { };
 
   pymeta3 = callPackage ../development/python-modules/pymeta3 { };
 
