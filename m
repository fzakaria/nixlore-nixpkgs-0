From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.pytest-cram: kill
Date: Tue, 14 Jul 2026 15:38:57 +0000
Message-ID: <541843.patch.e3cc9a21bed6@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/e3cc9a21bed67f78d80a6c444ab5b832a6d9d2c7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No updates for 6 years and no support for recent pytest versions as a
pytest plugin.
---
 .../python-modules/pytest-cram/default.nix    | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pytest-cram/default.nix

diff --git a/pkgs/development/python-modules/pytest-cram/default.nix b/pkgs/development/python-modules/pytest-cram/default.nix
deleted file mode 100644
index 674566e2301e..000000000000
--- a/pkgs/development/python-modules/pytest-cram/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pythonAtLeast,
-  setuptools,
-  pytest_7,
-  cram,
-  bash,
-}:
-
-buildPythonPackage rec {
-  pname = "pytest-cram";
-  version = "0.2.2";
-  pyproject = true;
-
-  # relies on the imp module
-  disabled = pythonAtLeast "3.12";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0405ymmrsv6ii2qhq35nxfjkb402sdb6d13xnk53jql3ybgmiqq0";
-    extension = "tar.gz";
-  };
-
-  postPatch = ''
-    substituteInPlace pytest_cram/tests/test_options.py \
-      --replace "/bin/bash" "${bash}/bin/bash"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ cram ];
-
-  # https://github.com/tbekolay/pytest-cram/issues/15
-  nativeCheckInputs = [ pytest_7 ];
-
-  # Remove __init__.py from tests folder, otherwise pytest raises an error that
-  # the imported and collected modules are different.
-  checkPhase = ''
-    rm pytest_cram/tests/__init__.py
-    pytest pytest_cram/ --ignore=pytest_cram/tests/test_examples.py
-  '';
-
-  meta = {
-    description = "Test command-line applications with pytest and cram";
-    homepage = "https://github.com/tbekolay/pytest-cram";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jluttine ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 331272ada82b..64a5f7b50f98 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -516,6 +516,7 @@ mapAliases {
   pysuez = throw "'pysuez' has been renamed to/replaced by 'pysuezv2'"; # Converted to throw 2025-10-29
   pytado = throw "'pytado' has been renamed to/replaced by 'python-tado'"; # Converted to throw 2025-10-29
   pytedee-async = aiotedee; # added 2025-07-06
+  pytest-cram = throw "'pytest-cram' was removed becaused it was unmaintained"; # added 2026-07-14
   pytest-kafka = throw "'pytest-kafka' was removed because it is no longer used"; # added 2026-06-17
   pytest-pep8 = throw "'pytest-pep8' has been renamed to/replaced by 'pytestpep8'"; # Converted to throw 2025-10-29
   pytest-subtests = throw "'pytest-subtests' has been integrated into pytest 9."; # Added 2026-01-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d27d3a058254..ccd8dd0347f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16062,8 +16062,6 @@ self: super: with self; {
 
   pytest-cov-stub = callPackage ../development/python-modules/pytest-cov-stub { };
 
-  pytest-cram = callPackage ../development/python-modules/pytest-cram { };
-
   pytest-datadir = callPackage ../development/python-modules/pytest-datadir { };
 
   pytest-datafiles = callPackage ../development/python-modules/pytest-datafiles { };
