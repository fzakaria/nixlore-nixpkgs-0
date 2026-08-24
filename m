From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-unrar: rename python3Packages.python-unrar -> python3Packages.unrar with alias
Date: Mon, 24 Aug 2026 23:08:00 +0000
Message-ID: <556246.patch.a387053c8dcb@nixpkgs.nixlore.dev>
In-Reply-To: <556246@nixpkgs.nixlore.dev>
References: <556246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556246/commits/a387053c8dcb7af1eeb249071fc7eb15691d7496
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamma-launcher/package.nix    |  2 +-
 .../python-modules/python-unrar/default.nix   | 45 -------------------
 .../python-unrar/use_nix_unrar_path.patch     | 13 ------
 .../python-modules/unrar/default.nix          | 45 +++++++++++++++++++
 .../unrar/use_nix_unrar_path.patch            | 13 ++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 7 files changed, 62 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-unrar/default.nix
 delete mode 100644 pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch
 create mode 100644 pkgs/development/python-modules/unrar/default.nix
 create mode 100644 pkgs/development/python-modules/unrar/use_nix_unrar_path.patch

diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
index c0a29cdfd513..8ada97e34ca9 100644
--- a/pkgs/by-name/ga/gamma-launcher/package.nix
+++ b/pkgs/by-name/ga/gamma-launcher/package.nix
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication rec {
     gitpython
     platformdirs
     py7zr
-    python-unrar
+    unrar
     requests
     tenacity
     tqdm
diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
deleted file mode 100644
index 8ca834799f11..000000000000
--- a/pkgs/development/python-modules/python-unrar/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  lib,
-  replaceVars,
-  buildPythonPackage,
-  fetchPypi,
-  unrar,
-  pytestCheckHook,
-  setuptools,
-}:
-buildPythonPackage rec {
-  pname = "unrar";
-  version = "0.4";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-skRHpbkwJL5gDvglVmi6I6MPRRF2V3tpFVnqE1n30WQ=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  patches = [
-    (replaceVars ./use_nix_unrar_path.patch {
-      unrar_lib_path = "${unrar}/lib/libunrar${stdenv.hostPlatform.extensions.sharedLibrary}";
-    })
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  doCheck = true;
-
-  pythonImportsCheck = [ "unrar" ];
-
-  meta = {
-    homepage = "http://github.com/matiasb/python-unrar";
-    changelog = "https://github.com/matiasb/python-unrar/releases/tag/v${version}";
-    description = "Wrapper for UnRAR library, plus a rarfile module on top of it";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ DrymarchonShaun ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch b/pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch
deleted file mode 100644
index 590315038abd..000000000000
--- a/pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/unrar/unrarlib.py b/unrar/unrarlib.py
-index 06df081..22c1dde 100644
---- a/unrar/unrarlib.py
-+++ b/unrar/unrarlib.py
-@@ -31,7 +31,7 @@ __all__ = ["RAROpenArchiveDataEx", "RARHeaderDataEx", "RAROpenArchiveEx",
-            "dostime_to_timetuple"]
- 
- 
--lib_path = os.environ.get('UNRAR_LIB_PATH', None)
-+lib_path = "@unrar_lib_path@"
- 
- # find and load unrar library
- unrarlib = None
diff --git a/pkgs/development/python-modules/unrar/default.nix b/pkgs/development/python-modules/unrar/default.nix
new file mode 100644
index 000000000000..8ca834799f11
--- /dev/null
+++ b/pkgs/development/python-modules/unrar/default.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  replaceVars,
+  buildPythonPackage,
+  fetchPypi,
+  unrar,
+  pytestCheckHook,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "unrar";
+  version = "0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-skRHpbkwJL5gDvglVmi6I6MPRRF2V3tpFVnqE1n30WQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  patches = [
+    (replaceVars ./use_nix_unrar_path.patch {
+      unrar_lib_path = "${unrar}/lib/libunrar${stdenv.hostPlatform.extensions.sharedLibrary}";
+    })
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "unrar" ];
+
+  meta = {
+    homepage = "http://github.com/matiasb/python-unrar";
+    changelog = "https://github.com/matiasb/python-unrar/releases/tag/v${version}";
+    description = "Wrapper for UnRAR library, plus a rarfile module on top of it";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ DrymarchonShaun ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/unrar/use_nix_unrar_path.patch b/pkgs/development/python-modules/unrar/use_nix_unrar_path.patch
new file mode 100644
index 000000000000..590315038abd
--- /dev/null
+++ b/pkgs/development/python-modules/unrar/use_nix_unrar_path.patch
@@ -0,0 +1,13 @@
+diff --git a/unrar/unrarlib.py b/unrar/unrarlib.py
+index 06df081..22c1dde 100644
+--- a/unrar/unrarlib.py
++++ b/unrar/unrarlib.py
+@@ -31,7 +31,7 @@ __all__ = ["RAROpenArchiveDataEx", "RARHeaderDataEx", "RAROpenArchiveEx",
+            "dostime_to_timetuple"]
+ 
+ 
+-lib_path = os.environ.get('UNRAR_LIB_PATH', None)
++lib_path = "@unrar_lib_path@"
+ 
+ # find and load unrar library
+ unrarlib = None
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b25dd07de114..2be1a8f91bd8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -594,6 +594,7 @@ mapAliases {
   python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
   python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
   python-u2flib-server = throw "'python-u2flib-server' has been removed, since it was broken and archived upstream"; # added 2025-11-08
+  python-unrar = unrar; # Added 2026-08-25
   python-unshare = throw "python-unshare was removed as unmaintained since 2016"; # added 2025-05-25
   python-zbar = zbar; # Added 2026-08-08
   python_docs_theme = throw "'python_docs_theme' has been renamed to/replaced by 'python-docs-theme'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23dc7623b151..8f931df31b25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17204,8 +17204,6 @@ self: super: with self; {
 
   python-ulid = callPackage ../development/python-modules/python-ulid { };
 
-  python-unrar = callPackage ../development/python-modules/python-unrar { inherit (pkgs) unrar; };
-
   python-utils = callPackage ../development/python-modules/python-utils { };
 
   python-vagrant = callPackage ../development/python-modules/python-vagrant { };
@@ -21952,6 +21950,8 @@ self: super: with self; {
 
   unpaddedbase64 = callPackage ../development/python-modules/unpaddedbase64 { };
 
+  unrar = callPackage ../development/python-modules/unrar { inherit (pkgs) unrar; };
+
   unrardll = callPackage ../development/python-modules/unrardll { };
 
   unrpa = callPackage ../development/python-modules/unrpa { };
