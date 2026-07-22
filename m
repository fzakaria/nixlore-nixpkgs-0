From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packges.uni-curses: rename from unicurses, fix build
Date: Wed, 22 Jul 2026 19:41:11 +0000
Message-ID: <544661.patch.deeac845d4a0@nixpkgs.nixlore.dev>
In-Reply-To: <544661@nixpkgs.nixlore.dev>
References: <544661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544661/commits/deeac845d4a0e09f1fc2cc3f90dda608c5439618
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuifimanager/package.nix      |  2 +-
 .../python-modules/uni-curses/default.nix     | 41 +++++++++++++++++++
 .../python-modules/unicurses/default.nix      | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  3 +-
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 46 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/python-modules/uni-curses/default.nix
 delete mode 100644 pkgs/development/python-modules/unicurses/default.nix

diff --git a/pkgs/by-name/tu/tuifimanager/package.nix b/pkgs/by-name/tu/tuifimanager/package.nix
index 1b59710031e3..4dab7e11b8a8 100644
--- a/pkgs/by-name/tu/tuifimanager/package.nix
+++ b/pkgs/by-name/tu/tuifimanager/package.nix
@@ -46,7 +46,7 @@ lib.throwIf (enableDragAndDrop && !hasDndSupport)
 
     dependencies = [
       python3Packages.send2trash
-      python3Packages.unicurses
+      python3Packages.uni-curses
     ]
     ++ (lib.optionals enableDragAndDrop [
       python3Packages.pynput
diff --git a/pkgs/development/python-modules/uni-curses/default.nix b/pkgs/development/python-modules/uni-curses/default.nix
new file mode 100644
index 000000000000..58e322334f69
--- /dev/null
+++ b/pkgs/development/python-modules/uni-curses/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  ncurses,
+  x256,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "uni-curses";
+  version = "3.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "Uni-Curses";
+    hash = "sha256-M4mjdmy2NSf5KiTVYznPy86bVgZB5u1vDi6GIH1Frc4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ x256 ];
+
+  # Necessary because ctypes.util.find_library does not find the ncurses libraries
+  postPatch = ''
+    substituteInPlace './unicurses/__init__.py' \
+      --replace-fail "find_library('ncursesw')" '"${ncurses}/lib/libncursesw.so.6"' \
+      --replace-fail "find_library('panelw')" '"${ncurses}/lib/libpanelw.so.6"'
+  '';
+
+  pythonImportsCheck = [ "unicurses" ];
+
+  meta = {
+    description = "Unified Curses Wrapper for Python";
+    homepage = "https://github.com/unicurses/unicurses";
+    changelog = "https://github.com/unicurses/unicurses/blob/v.${finalAttrs.version}/changelog.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ michaelBelsanti ];
+  };
+})
diff --git a/pkgs/development/python-modules/unicurses/default.nix b/pkgs/development/python-modules/unicurses/default.nix
deleted file mode 100644
index 261e219ced90..000000000000
--- a/pkgs/development/python-modules/unicurses/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  ncurses,
-  x256,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "unicurses";
-  version = "3.1.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "Uni-Curses";
-    hash = "sha256-M4mjdmy2NSf5KiTVYznPy86bVgZB5u1vDi6GIH1Frc4=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ x256 ];
-
-  # Necessary because ctypes.util.find_library does not find the ncurses libraries
-  postPatch = ''
-    substituteInPlace './unicurses/__init__.py' \
-      --replace-fail "find_library('ncursesw')" '"${ncurses}/lib/libncursesw.so.6"' \
-      --replace-fail "find_library('panelw')" '"${ncurses}/lib/libpanelw.so.6"'
-  '';
-
-  pythonImportsCheck = [ "unicurses" ];
-
-  meta = {
-    description = "Unified Curses Wrapper for Python";
-    homepage = "https://github.com/unicurses/unicurses";
-    changelog = "https://github.com/unicurses/unicurses/blob/v.${finalAttrs.version}/changelog.md";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ michaelBelsanti ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d50b7912c90e..a495cb3fccda 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -770,7 +770,8 @@ mapAliases {
   uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11
   uefi-firmware-parser = uefi-firmware; # Added 2026-08-19
   ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
-  unicode-slugify = throw "'unicode-slugify' has been removed because it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
+  unicode-slugify = throw "'unicode-slugify' has been removed becaues it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
+  unicurses = lib.warnOnInstantiate "'unicurses' has been renamed to 'uni-curses'" uni-curses; # Added 2026-07-22
   unifi = throw "'unifi' has been removed as upstream was archived in 2017"; # Added 2025-08-25
   unifiled = throw "'unifiled' has been removed because Home Assistant dropped the integration"; # Added 2026-06-04
   unittest-data-provider = throw "'unittest-data-provider' has been removed as it was unused, unmaintained, and upstream suggests 'pytest parameterize' instead."; # Added 2026-05-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 442708a80e23..6d3a3fb79ae8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21933,6 +21933,8 @@ self: super: with self; {
 
   unearth = callPackage ../development/python-modules/unearth { };
 
+  uni-curses = callPackage ../development/python-modules/uni-curses { };
+
   unicode-rbnf = callPackage ../development/python-modules/unicode-rbnf { };
 
   unicode-segmentation-rs = callPackage ../development/python-modules/unicode-segmentation-rs { };
@@ -21951,8 +21953,6 @@ self: super: with self; {
 
   unicrypto = callPackage ../development/python-modules/unicrypto { };
 
-  unicurses = callPackage ../development/python-modules/unicurses { };
-
   unidata-blocks = callPackage ../development/python-modules/unidata-blocks { };
 
   unidecode = callPackage ../development/python-modules/unidecode { };
