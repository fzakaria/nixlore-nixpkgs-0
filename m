From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parselmouth: fix pname
Date: Sat, 25 Jul 2026 20:01:47 +0000
Message-ID: <545730.patch.294de7382cb3@nixpkgs.nixlore.dev>
In-Reply-To: <545730@nixpkgs.nixlore.dev>
References: <545730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545730/commits/294de7382cb33eb4fb3985b50e9df6817d2525e0
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parselmouth/default.nix    | 65 -------------------
 .../praat-parselmouth/default.nix             | 65 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 68 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/development/python-modules/parselmouth/default.nix
 create mode 100644 pkgs/development/python-modules/praat-parselmouth/default.nix

diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
deleted file mode 100644
index 72400606894d..000000000000
--- a/pkgs/development/python-modules/parselmouth/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  cmake,
-  fetchFromGitHub,
-  future,
-  numpy,
-  pytest-lazy-fixture,
-  pytestCheckHook,
-  scikit-build,
-  setuptools,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "parselmouth";
-  version = "0.4.7";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "YannickJadoul";
-    repo = "Parselmouth";
-    tag = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-gogNiKZVQaAzu/VeP4+bg61GtdptZeNkQatcJ/cjXFI=";
-  };
-
-  configurePhase = ''
-    # doesn't happen automatically
-    export MAKEFLAGS=-j$NIX_BUILD_CORES
-  '';
-
-  build-system = [
-    cmake
-    scikit-build
-    setuptools
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  dependencies = [ numpy ];
-
-  doCheck = pythonOlder "3.13";
-
-  nativeCheckInputs = [
-    future
-    pytest-lazy-fixture
-    pytestCheckHook
-  ];
-
-  pytestFlags = [
-    "--run-praat-tests"
-    "-v"
-  ];
-
-  pythonImportsCheck = [ "parselmouth" ];
-
-  meta = {
-    description = "Praat in Python, the Pythonic way";
-    homepage = "https://github.com/YannickJadoul/Parselmouth";
-    changelog = "https://github.com/YannickJadoul/Parselmouth/releases/tag/${src.tag}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ derdennisop ];
-  };
-}
diff --git a/pkgs/development/python-modules/praat-parselmouth/default.nix b/pkgs/development/python-modules/praat-parselmouth/default.nix
new file mode 100644
index 000000000000..699eaa759d64
--- /dev/null
+++ b/pkgs/development/python-modules/praat-parselmouth/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  fetchFromGitHub,
+  future,
+  numpy,
+  pytest-lazy-fixture,
+  pytestCheckHook,
+  scikit-build,
+  setuptools,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "praat-parselmouth";
+  version = "0.4.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "YannickJadoul";
+    repo = "Parselmouth";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-gogNiKZVQaAzu/VeP4+bg61GtdptZeNkQatcJ/cjXFI=";
+  };
+
+  configurePhase = ''
+    # doesn't happen automatically
+    export MAKEFLAGS=-j$NIX_BUILD_CORES
+  '';
+
+  build-system = [
+    cmake
+    scikit-build
+    setuptools
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [ numpy ];
+
+  doCheck = pythonOlder "3.13";
+
+  nativeCheckInputs = [
+    future
+    pytest-lazy-fixture
+    pytestCheckHook
+  ];
+
+  pytestFlags = [
+    "--run-praat-tests"
+    "-v"
+  ];
+
+  pythonImportsCheck = [ "parselmouth" ];
+
+  meta = {
+    description = "Praat in Python, the Pythonic way";
+    homepage = "https://github.com/YannickJadoul/Parselmouth";
+    changelog = "https://github.com/YannickJadoul/Parselmouth/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 75eb24c0f3b4..3a23a0b7cbbc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -430,6 +430,7 @@ mapAliases {
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
   pandas-ta = throw "pandas-ta has been removed: abandoned upstream"; # added 2026-07-20
   paramz = throw "'paramz' has been removed as it is incompatible with Numpy 2"; # added 2025-11-10
+  parselmouth = praat-parselmouth; # added 2026-07-26
   password-entropy = warnAlias "'password-entropy' has been renamed to 'data-password-entropy'" data-password-entropy; # Added 2026-07-26
   PasteDeploy = throw "'PasteDeploy' has been renamed to/replaced by 'pastedeploy'"; # Converted to throw 2025-10-29
   patator = throw "'patator' has been removed as it was dependant on removed packages and broken"; # Added 2025-12-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fab74470676..458d105afa23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12823,8 +12823,6 @@ self: super: with self; {
 
   parsel = callPackage ../development/python-modules/parsel { };
 
-  parselmouth = callPackage ../development/python-modules/parselmouth { };
-
   parsimonious = callPackage ../development/python-modules/parsimonious { };
 
   parsley = callPackage ../development/python-modules/parsley { };
@@ -13538,6 +13536,8 @@ self: super: with self; {
 
   pq = callPackage ../development/python-modules/pq { };
 
+  praat-parselmouth = callPackage ../development/python-modules/praat-parselmouth { };
+
   prana-api-client = callPackage ../development/python-modules/prana-api-client { };
 
   prance = callPackage ../development/python-modules/prance { };
