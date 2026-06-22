From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mpire: remove
Date: Mon, 22 Jun 2026 09:52:59 +0000
Message-ID: <534195.patch.a1714ebd5a04@nixpkgs.nixlore.dev>
In-Reply-To: <534195@nixpkgs.nixlore.dev>
References: <534195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534195/commits/a1714ebd5a045bcfa56c8d583fe922ef05f01e64
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpire/default.nix          | 84 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 86 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mpire/default.nix

diff --git a/pkgs/development/python-modules/mpire/default.nix b/pkgs/development/python-modules/mpire/default.nix
deleted file mode 100644
index 74d5593be8ef..000000000000
--- a/pkgs/development/python-modules/mpire/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  wheel,
-  importlib-resources,
-  pygments,
-  tqdm,
-  flask,
-  multiprocess,
-  docutils,
-  sphinx,
-  sphinx-autodoc-typehints,
-  sphinx-rtd-theme,
-  sphinx-versions,
-  sphinxcontrib-images,
-  ipywidgets,
-  numpy,
-  rich,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "mpire";
-  version = "2.10.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sybrenjansen";
-    repo = "mpire";
-    tag = "v${version}";
-    hash = "sha256-6O+k8gSMCu4zhj7KzbsC5UUCU/TG/g3dYsGVuvcy25E=";
-  };
-
-  build-system = [
-    setuptools
-    wheel
-  ];
-
-  dependencies = [
-    importlib-resources
-    pygments
-    tqdm
-  ];
-
-  optional-dependencies = {
-    dashboard = [
-      flask
-    ];
-    dill = [
-      multiprocess
-    ];
-    docs = [
-      docutils
-      sphinx
-      sphinx-autodoc-typehints
-      sphinx-rtd-theme
-      sphinx-versions
-      sphinxcontrib-images
-    ];
-    testing = [
-      ipywidgets
-      multiprocess
-      numpy
-      rich
-    ];
-  };
-
-  pythonImportsCheck = [
-    "mpire"
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.testing;
-
-  enabledTestPaths = [ "tests" ];
-
-  meta = {
-    description = "Python package for easy multiprocessing, but faster than multiprocessing";
-    homepage = "https://pypi.org/project/mpire/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ booxter ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e99e55652476..92eebe54156e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -366,6 +366,7 @@ mapAliases {
   monarchmoney = throw "'monarchmoney' has been renamed to/replaced by 'monarchmoneycommunity'"; # Added 2026-03-05
   monkeytype = throw "'monkeytype' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   moretools = "'moretools' has been removed because it is unmaintained"; # Added 2026-01-19
+  mpire = throw "'mpire' has been removed because it is unused in Nixpkgs"; # Added 2026-06-22
   msldap-bad = throw "'msldap-bad' has been renamed to/replaced by 'badldap'"; # added 2025-11-06
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d0ef73df8c5..2fa1ed09f86d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10473,8 +10473,6 @@ self: super: with self; {
 
   mpi4py = callPackage ../development/python-modules/mpi4py { };
 
-  mpire = callPackage ../development/python-modules/mpire { };
-
   mpl-scatter-density = callPackage ../development/python-modules/mpl-scatter-density { };
 
   mpl-typst = callPackage ../development/python-modules/mpl-typst {
