From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.zbar: rename from python3Packages.python-zbar
Date: Sat, 08 Aug 2026 00:19:40 +0000
Message-ID: <550350.patch.0c2518e5116b@nixpkgs.nixlore.dev>
In-Reply-To: <550350@nixpkgs.nixlore.dev>
References: <550350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550350/commits/0c2518e5116bcd0f2e9462b45057781fbce14c80
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The metadata in setup.py name the package to be zbar, which setuptools
expect to match. This moves and renames the package so it matches pname
again
This also fixes `python3Packges.py-zbar` failing to eval after the rename
---
 pkgs/by-name/co/cobang/package.nix            |  2 +-
 .../python-modules/python-zbar/default.nix    | 57 -------------------
 .../python-modules/pyzbar/default.nix         |  4 +-
 .../python-modules/zbar/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 6 files changed, 63 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-zbar/default.nix
 create mode 100644 pkgs/development/python-modules/zbar/default.nix

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index a9346115640b..29d047671b6c 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -57,7 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gst-python
     pillow
     pygobject3
-    python-zbar
+    zbar
     qrcode
     typing-extensions
   ];
diff --git a/pkgs/development/python-modules/python-zbar/default.nix b/pkgs/development/python-modules/python-zbar/default.nix
deleted file mode 100644
index ae3b713ae203..000000000000
--- a/pkgs/development/python-modules/python-zbar/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pillow,
-  zbar,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "zbar";
-  version = "0.23.93";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mchehab";
-    repo = "zbar";
-    tag = version;
-    hash = "sha256-6gOqMsmlYy6TK+iYPIBsCPAk8tYDliZYMYeTOidl4XQ=";
-  };
-
-  postPatch = ''
-    cd python
-    substituteInPlace ./setup.py \
-      --replace-fail "version = '0.22.2'" "version = '0.23.93'"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pillow ];
-
-  buildInputs = [ zbar ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    #AssertionError: b'Y800' != 'Y800'
-    "test_format"
-    "test_new"
-    #Requires loading a recording device
-    #zbar.SystemError: <zbar.Processor object at 0x7ffff615a680>
-    "test_processing"
-    # Version too long?
-    # self.assertEqual(len(ver), 2)
-    "test_version"
-  ];
-
-  pythonImportsCheck = [ "zbar" ];
-
-  meta = {
-    description = "Python bindings for zbar";
-    homepage = "https://github.com/mchehab/zbar";
-    license = lib.licenses.lgpl21Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
index 3d91c626e2e4..e003b022bb6e 100644
--- a/pkgs/development/python-modules/pyzbar/default.nix
+++ b/pkgs/development/python-modules/pyzbar/default.nix
@@ -1,17 +1,17 @@
 {
   lib,
+  pkgs,
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   numpy,
   pillow,
-  zbar,
   pytestCheckHook,
   setuptools,
 }:
 
 let
-  zbar' = zbar.override {
+  zbar' = pkgs.zbar.override {
     enableVideo = false;
     withXorg = false;
   };
diff --git a/pkgs/development/python-modules/zbar/default.nix b/pkgs/development/python-modules/zbar/default.nix
new file mode 100644
index 000000000000..2fae4b1cafe4
--- /dev/null
+++ b/pkgs/development/python-modules/zbar/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pillow,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "zbar";
+  version = "0.23.93";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mchehab";
+    repo = "zbar";
+    tag = version;
+    hash = "sha256-6gOqMsmlYy6TK+iYPIBsCPAk8tYDliZYMYeTOidl4XQ=";
+  };
+
+  postPatch = ''
+    cd python
+    substituteInPlace ./setup.py \
+      --replace-fail "version = '0.22.2'" "version = '0.23.93'"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pillow ];
+
+  buildInputs = [ pkgs.zbar ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    #AssertionError: b'Y800' != 'Y800'
+    "test_format"
+    "test_new"
+    #Requires loading a recording device
+    #zbar.SystemError: <zbar.Processor object at 0x7ffff615a680>
+    "test_processing"
+    # Version too long?
+    # self.assertEqual(len(ver), 2)
+    "test_version"
+  ];
+
+  pythonImportsCheck = [ "zbar" ];
+
+  meta = {
+    description = "Python bindings for zbar";
+    homepage = "https://github.com/mchehab/zbar";
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 27bdc7782dfa..cddeb1a3c31a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -572,6 +572,7 @@ mapAliases {
   python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
   python-u2flib-server = throw "'python-u2flib-server' has been removed, since it was broken and archived upstream"; # added 2025-11-08
   python-unshare = throw "python-unshare was removed as unmaintained since 2016"; # added 2025-05-25
+  python-zbar = zbar; # Added 2026-08-08
   python_docs_theme = throw "'python_docs_theme' has been renamed to/replaced by 'python-docs-theme'"; # Converted to throw 2025-10-29
   python_fedora = throw "'python_fedora' has been renamed to/replaced by 'python-fedora'"; # Converted to throw 2025-10-29
   python_magic = throw "'python_magic' has been renamed to/replaced by 'python-magic'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 017ac7b28d25..15e529f96eb1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16956,8 +16956,6 @@ self: super: with self; {
 
   python-zaqarclient = callPackage ../development/python-modules/python-zaqarclient { };
 
-  python-zbar = callPackage ../development/python-modules/python-zbar { };
-
   python-zunclient = callPackage ../development/python-modules/python-zunclient { };
 
   python3-application = callPackage ../development/python-modules/python3-application { };
@@ -22633,6 +22631,8 @@ self: super: with self; {
 
   zarr = callPackage ../development/python-modules/zarr { };
 
+  zbar = callPackage ../development/python-modules/zbar { };
+
   zc-buildout = callPackage ../development/python-modules/zc-buildout { };
 
   zc-lockfile = callPackage ../development/python-modules/zc-lockfile { };
