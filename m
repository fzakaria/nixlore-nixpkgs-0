From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rbtools: drop
Date: Mon, 25 Aug 2025 00:56:52 +0000
Message-ID: <436621.patch.3b83eb7e5752@nixpkgs.nixlore.dev>
In-Reply-To: <436621@nixpkgs.nixlore.dev>
References: <436621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436621/commits/3b83eb7e57526a49d8c2e4e95949391240841081
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This software was broken for a long time, and after being repaired, it was abandoned by its maintainer. It should be removed.
---
 .../python-modules/housekeeping/default.nix   | 36 --------
 .../python-modules/kgb/default.nix            | 33 -------
 .../python-modules/pydiffx/default.nix        | 47 ----------
 .../python-modules/rbtools/default.nix        | 87 -------------------
 pkgs/top-level/python-aliases.nix             |  4 +
 pkgs/top-level/python-packages.nix            |  8 --
 6 files changed, 4 insertions(+), 211 deletions(-)
 delete mode 100644 pkgs/development/python-modules/housekeeping/default.nix
 delete mode 100644 pkgs/development/python-modules/kgb/default.nix
 delete mode 100644 pkgs/development/python-modules/pydiffx/default.nix
 delete mode 100644 pkgs/development/python-modules/rbtools/default.nix

diff --git a/pkgs/development/python-modules/housekeeping/default.nix b/pkgs/development/python-modules/housekeeping/default.nix
deleted file mode 100644
index 51032fd41b89..000000000000
--- a/pkgs/development/python-modules/housekeeping/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  typing-extensions,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "housekeeping";
-  version = "1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "beanbaginc";
-    repo = "housekeeping";
-    tag = "release-${version}";
-    hash = "sha256-hRWZSRoXscjkUm0NUpkM6pKEdoirN6ZmpjWlNgoyCVY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ typing-extensions ];
-
-  pythonImportsCheck = [ "housekeeping" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Reusable deprecation helpers for Python projects";
-    homepage = "https://github.com/beanbaginc/housekeeping";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/kgb/default.nix b/pkgs/development/python-modules/kgb/default.nix
deleted file mode 100644
index cc7c98fc6399..000000000000
--- a/pkgs/development/python-modules/kgb/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "kgb";
-  version = "7.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "beanbaginc";
-    repo = "kgb";
-    tag = "release-${version}";
-    hash = "sha256-hNJXoUIyrCB9PCWLCmN81F6pBRwZApDR6JWA0adyklw=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "kgb" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Python function spy support for unit tests";
-    homepage = "https://github.com/beanbaginc/kgb";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/pydiffx/default.nix b/pkgs/development/python-modules/pydiffx/default.nix
deleted file mode 100644
index 9e98c6b17fc0..000000000000
--- a/pkgs/development/python-modules/pydiffx/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  six,
-  pytestCheckHook,
-  kgb,
-}:
-
-buildPythonPackage rec {
-  pname = "pydiffx";
-  version = "1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "beanbaginc";
-    repo = "diffx";
-    tag = "pydiffx/release-${version}";
-    hash = "sha256-oJjHrg1X02SmNJKbWbTPc0kycI+jLj0C4eUFFXwb+TA=";
-  };
-
-  sourceRoot = "${src.name}/python";
-
-  postPatch = ''
-    substituteInPlace pydiffx/tests/testcases.py \
-      --replace-fail "assertRaisesRegexp" "assertRaisesRegex"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ six ];
-
-  pythonImportsCheck = [ "pydiffx" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    kgb
-  ];
-
-  meta = {
-    description = "DiffX file format and utilities";
-    homepage = "https://github.com/beanbaginc/diffx";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
deleted file mode 100644
index e39600d2eb93..000000000000
--- a/pkgs/development/python-modules/rbtools/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  isPy3k,
-  setuptools,
-  colorama,
-  texttable,
-  tqdm,
-  certifi,
-  housekeeping,
-  puremagic,
-  pydiffx,
-  typing-extensions,
-  importlib-metadata,
-  importlib-resources,
-  packaging,
-  pytestCheckHook,
-  pytest-env,
-  kgb,
-  gitSetupHook,
-  gitFull,
-  subversion,
-}:
-
-buildPythonPackage rec {
-  pname = "rbtools";
-  version = "5.2.1";
-  pyproject = true;
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "reviewboard";
-    repo = "rbtools";
-    tag = "release-${version}";
-    hash = "sha256-Ci9lHlP2X95y7ldHBbqb5qWozPj3TJ0AxeVhqzVsdFA=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    texttable
-    tqdm
-    colorama
-    certifi
-    housekeeping
-    puremagic
-    pydiffx
-    typing-extensions
-    importlib-metadata
-    importlib-resources
-    packaging
-  ];
-
-  pythonRelaxDeps = [ "pydiffx" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-env
-    kgb
-    gitSetupHook
-    gitFull
-    subversion
-  ];
-
-  disabledTestPaths = [
-    "rbtools/utils/tests/test_repository.py::RepositoryMatchTests::test_find_matching_server_repository_no_match" # AttributeError: 'APICache' object has no attribute 'db'
-    # kgb.errors.ExistingSpyError
-    "rbtools/utils/tests/test_repository.py::RepositoryMatchTests::test_find_matching_server_repository_with_mirror_path_match"
-    "rbtools/utils/tests/test_repository.py::RepositoryMatchTests::test_find_matching_server_repository_with_multiple_matches"
-    "rbtools/utils/tests/test_repository.py::RepositoryMatchTests::test_find_matching_server_repository_with_path_match"
-    "rbtools/diffs/tests/test_apple_diff_tool.py::AppleDiffToolTests::test_run_diff_file_with_text_differences" # AssertionError: b'---[38 chars]0000 +0000\n+++ /path2.txt\t2022-09-26 10:20:3[42 chars]ar\n' != b'---[38 chars]0000 -0700\n+++ /path2.txt\t2022-09-26 10:20:3[42 chars]ar\n'
-    # rbtools.utils.process.RunProcessError: Unexpected error executing the command: svn co file:///build/source/rbtools/clients/tests/testdata/svn-repo /build/rbtools._bw2ih4g/working/svn-repo
-    "rbtools/clients/tests/test_svn.py"
-    "rbtools/utils/tests/test_source_tree.py"
-    "rbtools/clients/tests/test_scanning.py::ScanningTests::test_scanning_nested_repos_1"
-    "rbtools/clients/tests/test_scanning.py::ScanningTests::test_scanning_nested_repos_2"
-  ];
-
-  meta = {
-    homepage = "https://www.reviewboard.org/docs/rbtools/dev/";
-    description = "RBTools is a set of command line tools for working with Review Board and RBCommons";
-    mainProgram = "rbt";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b5830cf6fe21..af1afed103f9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -336,6 +336,7 @@ mapAliases ({
   hkdf = throw "hkdf has been removed, as it is no longer maintained upstream."; # added 2024-10-04
   homeassistant-bring-api = bring-api; # added 2024-04-11
   homeassistant-pyozw = throw "homeassistant-pyozw has been removed, as it was packaged for home-assistant which has removed it as a dependency."; # added 2024-01-05
+  housekeeping = throw "housekeeping has been removed, since it is unmaintained"; # added 2025-08-25
   htmllaundry = throw "htmllaundry has been removed because it is abandoned"; # added 2024-06-04
   HTSeq = htseq; # added 2023-02-19
   hug = throw "hug was marked broken since 2021 and has not established compatibility with newer dependency versions. It has therefore been removed."; # added 2024-11-15
@@ -387,6 +388,7 @@ mapAliases ({
   keras-applications = throw "keras-applications has been removed because it's abandoned since 2022"; # added 2025-01-12
   keras-preprocessing = throw "keras-preprocessing has been removed because it's abandoned since 2024"; # added 2025-01-12
   keyring_24 = throw "keyring_24 has been removed, use keyring instead"; # added 2025-01-01
+  kgb = throw "kgb has been removed, since it is unmaintained"; # added 2025-08-25
   kivy-garden-modernmenu = throw "kivy-garden-modernmenu has been removed as it's abandoned since 2019"; # added 2505-05-25
   ldap = python-ldap; # added 2022-09-16
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
@@ -555,6 +557,7 @@ mapAliases ({
   pyblock = throw "pyblock has been removed, since it is abandoned and broken"; # added 2023-06-20
   pychart = throw "pychart does not support Python3"; # added 2025-03-23
   pycontracts = throw "pycontracts has been removed, since upstream is no longer active and it is broken on modern Python versions."; # added 2024-08-09
+  pydiffx = throw "pydiffx has been removed, since it is unmaintained"; # added 2025-08-25
   pydns = py3dns; # added 2024-10-25
   pydrive = throw "pydrive is broken and deprecated and has been replaced with pydrive2."; # added 2022-06-01
   pyephember = throw "pyephember was removed because Home Assistant switched to pyephember2"; # added 2025-05-07
@@ -701,6 +704,7 @@ mapAliases ({
   radio_beam = radio-beam; # added 2023-11-04
   ratelimiter = throw "ratelimiter has been removed, since it is unmaintained and broken"; # added 2023-10-21
   rauth = throw "rauth has beed removed, since it is unmaintained upstream"; # added 2024-07-27
+  rbtools = throw "rbtools has been removed, since it is unmaintained"; # added 2025-08-25
   rdflib-jsonld = throw "rdflib-jsonld is not compatible with rdflib 6"; # added 2021-11-05
   readme_renderer = readme-renderer; # added 2024-01-07
   recaptcha_client = throw "recaptcha_client has been removed since it is no longer maintained"; # added 2023-10-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3429aee40ea..c3a04b8552fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6656,8 +6656,6 @@ self: super: with self; {
 
   horizon-eda = callPackage ../development/python-modules/horizon-eda { inherit (pkgs) horizon-eda; };
 
-  housekeeping = callPackage ../development/python-modules/housekeeping { };
-
   howdoi = callPackage ../development/python-modules/howdoi { };
 
   hpack = callPackage ../development/python-modules/hpack { };
@@ -7749,8 +7747,6 @@ self: super: with self; {
 
   kfactory = callPackage ../development/python-modules/kfactory { };
 
-  kgb = callPackage ../development/python-modules/kgb { };
-
   khanaa = callPackage ../development/python-modules/khanaa { };
 
   kicad = toPythonModule (pkgs.kicad.override { python3 = python; }).src;
@@ -12733,8 +12729,6 @@ self: super: with self; {
 
   pydicom-seg = callPackage ../development/python-modules/pydicom-seg { };
 
-  pydiffx = callPackage ../development/python-modules/pydiffx { };
-
   pydigiham = callPackage ../development/python-modules/pydigiham { };
 
   pydiscourse = callPackage ../development/python-modules/pydiscourse { };
@@ -15531,8 +15525,6 @@ self: super: with self; {
 
   razdel = callPackage ../development/python-modules/razdel { };
 
-  rbtools = callPackage ../development/python-modules/rbtools { };
-
   rchitect = callPackage ../development/python-modules/rchitect { };
 
   rclone-python = callPackage ../development/python-modules/rclone-python { };
