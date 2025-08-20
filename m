From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.filesplit, python312Packages.pysidesix-frameless-window, python312Packages.pyside6-fluent-widgets: drop
Date: Wed, 20 Aug 2025 06:00:33 +0000
Message-ID: <435182.patch.aa4dd450b368@nixpkgs.nixlore.dev>
In-Reply-To: <435182@nixpkgs.nixlore.dev>
References: <435182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435182/commits/aa4dd450b368975e09e5d8fdb71e0436b781f4e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally added for video-subtitle-extractor, but the PR related to video-subtitle-extractor has been closed, and it is very difficult to continue maintaining these packages.
---
 .../python-modules/filesplit/default.nix      | 30 -------------
 .../pyside6-fluent-widgets/default.nix        | 42 -------------------
 .../pysidesix-frameless-window/default.nix    | 36 ----------------
 pkgs/top-level/python-aliases.nix             |  3 ++
 pkgs/top-level/python-packages.nix            |  8 ----
 5 files changed, 3 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/development/python-modules/filesplit/default.nix
 delete mode 100644 pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
 delete mode 100644 pkgs/development/python-modules/pysidesix-frameless-window/default.nix

diff --git a/pkgs/development/python-modules/filesplit/default.nix b/pkgs/development/python-modules/filesplit/default.nix
deleted file mode 100644
index 6c5f1bc14c93..000000000000
--- a/pkgs/development/python-modules/filesplit/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "filesplit";
-  version = "4.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ram-jayapalan";
-    repo = "filesplit";
-    tag = "v${version}";
-    hash = "sha256-QttXCK/IalnOVilWQaE0FYhFglQ1nXDLUX3nOFI5Vrc=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "filesplit" ];
-
-  meta = {
-    description = "Split file into multiple chunks based on the given size";
-    homepage = "https://github.com/ram-jayapalan/filesplit";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix b/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
deleted file mode 100644
index 0424137ed345..000000000000
--- a/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  pyside6,
-  pysidesix-frameless-window,
-  darkdetect,
-}:
-
-buildPythonPackage rec {
-  pname = "pyside6-fluent-widgets";
-  version = "1.8.4";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "pyside6_fluent_widgets";
-    inherit version;
-    hash = "sha256-DtyldvNqdjca0Os2au1WSqyH9gLkQt8ryNrunZuUEus=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pyside6
-    pysidesix-frameless-window
-    darkdetect
-  ];
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "qfluentwidgets" ];
-
-  meta = {
-    description = "Fluent design widgets library based on PySide6";
-    homepage = "https://github.com/zhiyiYo/PyQt-Fluent-Widgets";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/pysidesix-frameless-window/default.nix b/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
deleted file mode 100644
index 4180793dee5d..000000000000
--- a/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  pyside6,
-}:
-
-buildPythonPackage rec {
-  pname = "pysidesix-frameless-window";
-  version = "0.7.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "pysidesix_frameless_window";
-    inherit version;
-    hash = "sha256-6a9xyTQOYIo0WWuLXVrOvYGAdoFXJNbR21q4FLyDKEQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pyside6 ];
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "qframelesswindow" ];
-
-  meta = {
-    description = "Frameless window based on PySide6";
-    homepage = "https://github.com/zhiyiYo/PyQt-Frameless-Window";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ca53096917a3..a505836ad7dd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -258,6 +258,7 @@ mapAliases ({
   fenics = throw "fenics has been removed, use fenics-dolfinx instead"; # added 2025-08-07
   filebrowser_safe = filebrowser-safe; # added 2024-01-03
   filemagic = throw "inactive since 2014, so use python-magic instead"; # added 2022-11-19
+  filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   flaskbabel = flask-babel; # added 2023-01-19
   flask-babelex = throw "flask-babelex package has been removed, use flask-babel instead"; # added 2024-10-07
   flask_assets = flask-assets; # added 2023-08-23
@@ -626,6 +627,8 @@ mapAliases ({
   py-scrypt = scrypt; # added 2025-08-07
   pysha3 = throw "pysha3 has been removed, use safe-pysha3 instead"; # added 2023-05-20
   pysimplegui = throw "pysimplegui update to v5 broke the package, it now needs a license key to decrypt the source code"; # added 2024-09-16
+  pyside6-fluent-widgets = throw "pyside6-fluent-widgets has been removed, since it is unmaintained"; # added 2025-08-20
+  pysidesix-frameless-window = throw "pysidesix-frameless-window has been removed, since it is unmaintained"; # added 2025-08-20
   pysmart-smartx = pysmart; # added 2021-10-22
   pySmartDL = pysmartdl; # added 2023-10-11
   pysmi-lextudio = pysmi; # added 2024-07-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf11b8374764..646dc6ef4228 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5125,8 +5125,6 @@ self: super: with self; {
 
   files-to-prompt = callPackage ../development/python-modules/files-to-prompt { };
 
-  filesplit = callPackage ../development/python-modules/filesplit { };
-
   filetype = callPackage ../development/python-modules/filetype { };
 
   filterpy = callPackage ../development/python-modules/filterpy { };
@@ -13982,14 +13980,8 @@ self: super: with self; {
     callPackage ../development/python-modules/pyside6 { inherit (pkgs) cmake ninja; }
   );
 
-  pyside6-fluent-widgets = callPackage ../development/python-modules/pyside6-fluent-widgets { };
-
   pyside6-qtads = callPackage ../development/python-modules/pyside6-qtads { };
 
-  pysidesix-frameless-window =
-    callPackage ../development/python-modules/pysidesix-frameless-window
-      { };
-
   pysigma = callPackage ../development/python-modules/pysigma { };
 
   pysigma-backend-elasticsearch =
