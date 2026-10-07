From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.pyacaia-async: replaced by aioacaia
Date: Wed, 07 Oct 2026 18:12:22 +0000
Message-ID: <571450.patch.afe8c187f6d4@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/afe8c187f6d44b526a190a760bce1324c258dc50
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyacaia-async/default.nix  | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyacaia-async/default.nix

diff --git a/pkgs/development/python-modules/pyacaia-async/default.nix b/pkgs/development/python-modules/pyacaia-async/default.nix
deleted file mode 100644
index 5a8ebba752df..000000000000
--- a/pkgs/development/python-modules/pyacaia-async/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  bleak,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  wheel,
-}:
-
-buildPythonPackage rec {
-  pname = "pyacaia-async";
-  version = "0.1.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "pyacaia_async";
-    inherit version;
-    hash = "sha256-RwiASn6mD6BhZByoHVqaCH7koVhN5wQorG2l51wFAcI=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
-
-  propagatedBuildInputs = [ bleak ];
-
-  # Module has no tests in PyPI releases
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyacaia_async" ];
-
-  meta = {
-    description = "Module to interact with Acaia scales";
-    homepage = "https://github.com/zweckj/pyacaia_async";
-    license = with lib.licenses; [
-      gpl3Only
-      mit
-    ];
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2b43f8cf4100..f293cd410ee5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -524,6 +524,7 @@ mapAliases {
   py-multiaddr = multiaddr; # added 2026-06-27
   py-scrypt = scrypt; # added 2025-08-07
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
+  pyacaia-async = throw "'pyacaia-async' has been renamed to/replaced by 'aioacaia'"; # added 2026-08-26
   pybind11-protobuf = throw "'pybind11-protobuf' was only used by or-tools, and with some overrides, so vendored in there until it's used in other places."; # Converted to throw 2025-11-06
   pycategories = throw "'pycategories' has been removed as it was broken and unmaintained"; # added 2025-11-08
   PyChromecast = throw "'PyChromecast' has been renamed to/replaced by 'pychromecast'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb7a7171c530..706cf7987f30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14438,8 +14438,6 @@ self: super: with self; {
     }
   );
 
-  pyacaia-async = callPackage ../development/python-modules/pyacaia-async { };
-
   pyacoustid = callPackage ../development/python-modules/pyacoustid { };
 
   pyadjoint-ad = callPackage ../development/python-modules/pyadjoint-ad { };
