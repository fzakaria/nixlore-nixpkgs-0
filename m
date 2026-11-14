From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glueviz: rename to glue-core
Date: Sat, 14 Nov 2026 15:54:21 +0000
Message-ID: <588247.patch.9f7ecb8e7859@nixpkgs.nixlore.dev>
In-Reply-To: <588247@nixpkgs.nixlore.dev>
References: <588247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588247/commits/9f7ecb8e7859d97ff784cef9023223d0ff3cb11d
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 .../python-modules/glue-core/default.nix      | 87 +++++++++++++++++++
 .../python-modules/glueviz/default.nix        | 87 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 89 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/development/python-modules/glue-core/default.nix
 delete mode 100644 pkgs/development/python-modules/glueviz/default.nix

diff --git a/pkgs/development/python-modules/glue-core/default.nix b/pkgs/development/python-modules/glue-core/default.nix
new file mode 100644
index 000000000000..aa11fc9dd809
--- /dev/null
+++ b/pkgs/development/python-modules/glue-core/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  astropy,
+  dill,
+  echo,
+  fast-histogram,
+  h5py,
+  ipython,
+  matplotlib,
+  mpl-scatter-density,
+  numpy,
+  openpyxl,
+  pandas,
+  pyqt-builder,
+  pytestCheckHook,
+  qt6,
+  scipy,
+  setuptools,
+  setuptools-scm,
+  shapely,
+  xlrd,
+}:
+
+buildPythonPackage rec {
+  pname = "glue-core";
+  version = "1.27.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "glue-viz";
+    repo = "glue";
+    tag = "v${version}";
+    hash = "sha256-9uILbcf/Fy0GT4WG+NuGKmbiQIjrAFeOlCCYau1mHqg=";
+  };
+
+  buildInputs = [ pyqt-builder ];
+
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    astropy
+    dill
+    echo
+    fast-histogram
+    h5py
+    ipython
+    matplotlib
+    mpl-scatter-density
+    numpy
+    openpyxl
+    pandas
+    scipy
+    setuptools
+    shapely
+    xlrd
+  ];
+
+  dontConfigure = true;
+
+  # collecting ... qt.qpa.xcb: could not connect to display
+  # qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
+  doCheck = false;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "glue" ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = {
+    homepage = "https://glueviz.org";
+    description = "Linked Data Visualizations Across Multiple Files";
+    license = lib.licenses.bsd3; # https://github.com/glue-viz/glue/blob/main/LICENSE
+    maintainers = with lib.maintainers; [ ifurther ];
+  };
+}
diff --git a/pkgs/development/python-modules/glueviz/default.nix b/pkgs/development/python-modules/glueviz/default.nix
deleted file mode 100644
index 4c698cf396b1..000000000000
--- a/pkgs/development/python-modules/glueviz/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  astropy,
-  dill,
-  echo,
-  fast-histogram,
-  h5py,
-  ipython,
-  matplotlib,
-  mpl-scatter-density,
-  numpy,
-  openpyxl,
-  pandas,
-  pyqt-builder,
-  pytestCheckHook,
-  qt6,
-  scipy,
-  setuptools,
-  setuptools-scm,
-  shapely,
-  xlrd,
-}:
-
-buildPythonPackage rec {
-  pname = "glueviz";
-  version = "1.27.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "glue-viz";
-    repo = "glue";
-    tag = "v${version}";
-    hash = "sha256-9uILbcf/Fy0GT4WG+NuGKmbiQIjrAFeOlCCYau1mHqg=";
-  };
-
-  buildInputs = [ pyqt-builder ];
-
-  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    astropy
-    dill
-    echo
-    fast-histogram
-    h5py
-    ipython
-    matplotlib
-    mpl-scatter-density
-    numpy
-    openpyxl
-    pandas
-    scipy
-    setuptools
-    shapely
-    xlrd
-  ];
-
-  dontConfigure = true;
-
-  # collecting ... qt.qpa.xcb: could not connect to display
-  # qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
-  doCheck = false;
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "glue" ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  meta = {
-    homepage = "https://glueviz.org";
-    description = "Linked Data Visualizations Across Multiple Files";
-    license = lib.licenses.bsd3; # https://github.com/glue-viz/glue/blob/main/LICENSE
-    maintainers = with lib.maintainers; [ ifurther ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d3a261560350..f9db63d967b2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -312,6 +312,7 @@ mapAliases {
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
   GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
   gitterpy = throw "'gitterpy' was removed. The service was migrated to Matrix"; # Added 2026-06-04
+  glueviz = throw "'glueviz' has been renamed to/replaced by 'glue-core'"; # Added 2026-11-14
   google-cloud-iot = throw "google-cloud-iot has been removed, as it has been archived upstream in 2023"; # added 2026-11-07
   google_api_python_client = throw "'google_api_python_client' has been renamed to/replaced by 'google-api-python-client'"; # Converted to throw 2025-10-29
   googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d097bd269e65..6c9d693f690c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7027,7 +7027,7 @@ self: super: with self; {
 
   glom = callPackage ../development/python-modules/glom { };
 
-  glueviz = callPackage ../development/python-modules/glueviz { };
+  glue-core = callPackage ../development/python-modules/glue-core { };
 
   gluonts = callPackage ../development/python-modules/gluonts { };
 
