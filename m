From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.changefinder: drop
Date: Tue, 14 Jul 2026 22:52:21 +0000
Message-ID: <541974.patch.c281ead2c563@nixpkgs.nixlore.dev>
In-Reply-To: <541974@nixpkgs.nixlore.dev>
References: <541974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541974/commits/c281ead2c563af41a5678273e80616f545da3b3e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/changefinder/default.nix   | 47 -------------------
 .../changefinder/fix_test_invocation.patch    | 13 -----
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/development/python-modules/changefinder/default.nix
 delete mode 100644 pkgs/development/python-modules/changefinder/fix_test_invocation.patch

diff --git a/pkgs/development/python-modules/changefinder/default.nix b/pkgs/development/python-modules/changefinder/default.nix
deleted file mode 100644
index c9227d61f38e..000000000000
--- a/pkgs/development/python-modules/changefinder/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
-  numpy,
-  scipy,
-  statsmodels,
-}:
-
-buildPythonPackage {
-  pname = "changefinder";
-  version = "unstable-2024-03-24";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "shunsukeaihara";
-    repo = "changefinder";
-    rev = "58c8c32f127b9e46f9823f36221f194bdb6f3f8b";
-    hash = "sha256-1If0gIsMU8673fKSSHVMvDgR1UnYgM/4HiyvZJ9T6VM=";
-  };
-
-  patches = [ ./fix_test_invocation.patch ];
-
-  build-system = [ setuptools ];
-
-  pythonRemoveDeps = [ "nose" ];
-
-  dependencies = [
-    numpy
-    scipy
-    statsmodels
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-  enabledTestPaths = [ "test/test.py" ];
-
-  pythonImportsCheck = [ "changefinder" ];
-
-  meta = {
-    description = "Online Change-Point Detection library based on ChangeFinder algorithm";
-    homepage = "https://github.com/shunsukeaihara/changefinder";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/changefinder/fix_test_invocation.patch b/pkgs/development/python-modules/changefinder/fix_test_invocation.patch
deleted file mode 100644
index f02e2e36d4b5..000000000000
--- a/pkgs/development/python-modules/changefinder/fix_test_invocation.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/test/test.py b/test/test.py
-index 85a9f4e..a5f44fd 100644
---- a/test/test.py
-+++ b/test/test.py
-@@ -4,7 +4,7 @@ import numpy as np
- 
- 
- class TestChangeFinder():
--    def setup(self):
-+    def setup_method(self):
-         self._term = 30
-         self._smooth = 7
-         self._order = 1
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 16df0610345a..bf0f2c26abc6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -143,6 +143,7 @@ mapAliases {
   casbin = pycasbin; # added 2025-06-12
   cchardet = throw "'cchardet' has been renamed to/replaced by 'faust-cchardet'"; # Converted to throw 2025-10-29
   chai = throw "'chai' has been removed as it is no longer maintained upstream and the repository was archived"; # Added 2026-06-08
+  changefinder = throw "'changefinder' has been removed because it was unmaintained upstream"; # Added 2026-08-07
   characteristic = throw "'characteristic' has been removed because it is no longer maintained upstream"; # Added 2026-01-14
   chart-studio = throw "'chart-studio' has been removed as it is no longer maintained upstream"; # Added 2026-03-12
   chromeprint = throw "'chromaprint' was removed as it depended on m2r which was removed."; # Added 2026-05-27
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ccb3285fe6d..96fb8f144a4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3032,8 +3032,6 @@ self: super: with self; {
 
   chameleon = callPackage ../development/python-modules/chameleon { };
 
-  changefinder = callPackage ../development/python-modules/changefinder { };
-
   changelog-chug = callPackage ../development/python-modules/changelog-chug { };
 
   channels = callPackage ../development/python-modules/channels { };
