From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages: allow by-name folder migration and migrate buildcatrust and result
Date: Wed, 08 Oct 2025 12:24:50 +0000
Message-ID: <449896.patch.d872f492a19d@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896/commits/d872f492a19d8d632d2fca7d866e94f94c46e7ce
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore                                    |  2 +-
 ci/OWNERS                                     |  2 +-
 .../python-modules/buildcatrust/default.nix   | 40 -------------------
 .../by-name/bu/buildcatrust/package.nix       | 40 +++++++++++++++++++
 .../by-name/re/result/package.nix             | 40 +++++++++++++++++++
 .../python-modules/result/default.nix         | 40 -------------------
 pkgs/top-level/python-packages.nix            | 12 +++---
 7 files changed, 89 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/development/python-modules/buildcatrust/default.nix
 create mode 100644 pkgs/development/python-modules/by-name/bu/buildcatrust/package.nix
 create mode 100644 pkgs/development/python-modules/by-name/re/result/package.nix
 delete mode 100644 pkgs/development/python-modules/result/default.nix

diff --git a/.gitignore b/.gitignore
index 4327aeb119e5..64df61987da4 100644
--- a/.gitignore
+++ b/.gitignore
@@ -13,7 +13,7 @@ result-*
 result
 repl-result-*
 tags
-!pkgs/development/python-modules/result
+!pkgs/development/python-modules/by-name/re/result
 /doc/NEWS.html
 /doc/NEWS.txt
 /doc/manual.html
diff --git a/ci/OWNERS b/ci/OWNERS
index 93fc4a0f2745..a8b6c8dccbc8 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -254,7 +254,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 # Certificate Authorities
 pkgs/by-name/ca/cacert @ajs124 @lukegb @mweinelt
 pkgs/development/libraries/nss/ @ajs124 @lukegb @mweinelt
-pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
+pkgs/development/python-modules/by-name/bu/buildcatrust/ @ajs124 @lukegb @mweinelt
 
 # Java
 /doc/languages-frameworks/java.section.md @NixOS/java
diff --git a/pkgs/development/python-modules/buildcatrust/default.nix b/pkgs/development/python-modules/buildcatrust/default.nix
deleted file mode 100644
index 957b0a7c41fc..000000000000
--- a/pkgs/development/python-modules/buildcatrust/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  flit-core,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "buildcatrust";
-  version = "0.4.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-GYw/RN1OK5fqo3em8hia2l/IwN76hnPnFuYprqeX144=";
-  };
-
-  nativeBuildInputs = [ flit-core ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTestPaths = [
-    # Non-hermetic, needs internet access (e.g. attempts to retrieve NSS store).
-    "buildcatrust/tests/test_nonhermetic.py"
-  ];
-
-  pythonImportsCheck = [
-    "buildcatrust"
-    "buildcatrust.cli"
-  ];
-
-  meta = {
-    description = "Build SSL/TLS trust stores";
-    mainProgram = "buildcatrust";
-    homepage = "https://github.com/lukegb/buildcatrust";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lukegb ];
-  };
-}
diff --git a/pkgs/development/python-modules/by-name/bu/buildcatrust/package.nix b/pkgs/development/python-modules/by-name/bu/buildcatrust/package.nix
new file mode 100644
index 000000000000..957b0a7c41fc
--- /dev/null
+++ b/pkgs/development/python-modules/by-name/bu/buildcatrust/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  flit-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "buildcatrust";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GYw/RN1OK5fqo3em8hia2l/IwN76hnPnFuYprqeX144=";
+  };
+
+  nativeBuildInputs = [ flit-core ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Non-hermetic, needs internet access (e.g. attempts to retrieve NSS store).
+    "buildcatrust/tests/test_nonhermetic.py"
+  ];
+
+  pythonImportsCheck = [
+    "buildcatrust"
+    "buildcatrust.cli"
+  ];
+
+  meta = {
+    description = "Build SSL/TLS trust stores";
+    mainProgram = "buildcatrust";
+    homepage = "https://github.com/lukegb/buildcatrust";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/development/python-modules/by-name/re/result/package.nix b/pkgs/development/python-modules/by-name/re/result/package.nix
new file mode 100644
index 000000000000..2d7640b34fb0
--- /dev/null
+++ b/pkgs/development/python-modules/by-name/re/result/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "result";
+  version = "0.17.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rustedpy";
+    repo = "result";
+    rev = "v${version}";
+    hash = "sha256-o+7qKxGQCeMUnsmEReggvf+XwQWFHRCYArYk3DxCa50=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "result" ];
+
+  meta = {
+    description = "Rust-like result type for Python";
+    homepage = "https://github.com/rustedpy/result";
+    changelog = "https://github.com/rustedpy/result/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emattiza ];
+  };
+}
diff --git a/pkgs/development/python-modules/result/default.nix b/pkgs/development/python-modules/result/default.nix
deleted file mode 100644
index 2d7640b34fb0..000000000000
--- a/pkgs/development/python-modules/result/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "result";
-  version = "0.17.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "rustedpy";
-    repo = "result";
-    rev = "v${version}";
-    hash = "sha256-o+7qKxGQCeMUnsmEReggvf+XwQWFHRCYArYk3DxCa50=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "result" ];
-
-  meta = {
-    description = "Rust-like result type for Python";
-    homepage = "https://github.com/rustedpy/result";
-    changelog = "https://github.com/rustedpy/result/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emattiza ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13735ac2daf2..411f031168ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6,7 +6,13 @@
 #
 # For more details, please see the Python section in the Nixpkgs manual.
 
-self: super: with self; {
+self: super:
+with self;
+
+# Import packages from by-name structure
+(import ./by-name-overlay.nix ../development/python-modules/by-name self super)
+
+// {
 
   bootstrap = lib.recurseIntoAttrs {
     flit-core = toPythonModule (callPackage ../development/python-modules/bootstrap/flit-core { });
@@ -2325,8 +2331,6 @@ self: super: with self; {
 
   build = callPackage ../development/python-modules/build { };
 
-  buildcatrust = callPackage ../development/python-modules/buildcatrust { };
-
   buildstream-plugins = callPackage ../development/python-modules/buildstream-plugins { };
 
   bumble = callPackage ../development/python-modules/bumble { };
@@ -16464,8 +16468,6 @@ self: super: with self; {
 
   restview = callPackage ../development/python-modules/restview { };
 
-  result = callPackage ../development/python-modules/result { };
-
   resvg-py = callPackage ../development/python-modules/resvg-py { };
 
   rethinkdb = callPackage ../development/python-modules/rethinkdb { };
