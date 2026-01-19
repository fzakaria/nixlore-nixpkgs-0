From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.zetup: drop
Date: Mon, 19 Jan 2026 17:01:33 +0000
Message-ID: <481693.patch.a1fdfe42c86e@nixpkgs.nixlore.dev>
In-Reply-To: <481693@nixpkgs.nixlore.dev>
References: <481693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481693/commits/a1fdfe42c86eac975a0776038a6a38192aa0c509
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zetup/default.nix          | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zetup/default.nix

diff --git a/pkgs/development/python-modules/zetup/default.nix b/pkgs/development/python-modules/zetup/default.nix
deleted file mode 100644
index 56e672f29aa9..000000000000
--- a/pkgs/development/python-modules/zetup/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  nbconvert,
-  path,
-  pytestCheckHook,
-  setuptools-scm,
-  pythonAtLeast,
-}:
-
-buildPythonPackage rec {
-  pname = "zetup";
-  version = "0.2.64";
-  format = "setuptools";
-
-  # https://github.com/zimmermanncode/zetup/issues/4
-  disabled = pythonAtLeast "3.10";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "b8a9bdcfa4b705d72b55b218658bc9403c157db7b57a14158253c98d03ab713d";
-  };
-
-  # Python > 3.7 compatibility
-  postPatch = ''
-    substituteInPlace zetup/zetup_config.py \
-      --replace "'3.7']" "'3.7', '3.8', '3.9', '3.10']"
-  '';
-
-  checkPhase = ''
-    py.test test -k "not TestObject" --deselect=test/test_zetup_config.py::test_classifiers
-  '';
-
-  propagatedBuildInputs = [ setuptools-scm ];
-
-  nativeCheckInputs = [
-    path
-    nbconvert
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "zetup" ];
-
-  meta = {
-    description = "Zimmermann's Extensible Tools for Unified Project setups";
-    homepage = "https://github.com/zimmermanncode/zetup";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 238ac418719e..7ab20c936134 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -537,6 +537,7 @@ mapAliases {
   z3 = throw "'z3' has been renamed to/replaced by 'z3-solver'"; # Converted to throw 2025-10-29
   zc-buildout221 = throw "'zc-buildout221' has been renamed to/replaced by 'zc-buildout'"; # Converted to throw 2025-10-29
   zc_lockfile = throw "'zc_lockfile' has been renamed to/replaced by 'zc-lockfile'"; # Converted to throw 2025-10-29
+  zetup = "'zetup' has been removed because it is unmaintained"; # Added 2026-01-19
   zope_component = throw "'zope_component' has been renamed to/replaced by 'zope-component'"; # Converted to throw 2025-10-29
   zope_configuration = throw "'zope_configuration' has been renamed to/replaced by 'zope-configuration'"; # Converted to throw 2025-10-29
   zope_contenttype = throw "'zope_contenttype' has been renamed to/replaced by 'zope-contenttype'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c93f818a2d8..b3fb192c8870 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21118,8 +21118,6 @@ self: super: with self; {
 
   zerorpc = callPackage ../development/python-modules/zerorpc { };
 
-  zetup = callPackage ../development/python-modules/zetup { };
-
   zeversolar = callPackage ../development/python-modules/zeversolar { };
 
   zeversolarlocal = callPackage ../development/python-modules/zeversolarlocal { };
