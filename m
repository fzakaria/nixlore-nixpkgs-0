From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] python3Packages.shaperglot: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:59 +0000
Message-ID: <482889.patch.583721d63570@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/583721d63570d356b786d515adccdddb8451065b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaperglot/package.nix        |  5 ++
 pkgs/by-name/sh/shaperglot/unwrapped.nix      | 67 +++++++++++++++++++
 .../python-modules/shaperglot/default.nix     | 67 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 73 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/sh/shaperglot/package.nix
 create mode 100644 pkgs/by-name/sh/shaperglot/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/shaperglot/default.nix

diff --git a/pkgs/by-name/sh/shaperglot/package.nix b/pkgs/by-name/sh/shaperglot/package.nix
new file mode 100644
index 000000000000..6b1d792f64d7
--- /dev/null
+++ b/pkgs/by-name/sh/shaperglot/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.shaperglot
diff --git a/pkgs/by-name/sh/shaperglot/unwrapped.nix b/pkgs/by-name/sh/shaperglot/unwrapped.nix
new file mode 100644
index 000000000000..16492234750e
--- /dev/null
+++ b/pkgs/by-name/sh/shaperglot/unwrapped.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gflanguages,
+  num2words,
+  protobuf,
+  pytestCheckHook,
+  pyyaml,
+  setuptools-scm,
+  setuptools,
+  strictyaml,
+  termcolor,
+  ufo2ft,
+  vharfbuzz,
+  youseedee,
+}:
+
+buildPythonPackage rec {
+  pname = "shaperglot";
+  version = "0.6.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "shaperglot";
+    tag = "v${version}";
+    hash = "sha256-O6z7TJpC54QkqX5/G1HKSvaDYty7B9BnCQ4FpsLsEMs=";
+  };
+
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=75.0.0" "setuptools"
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    gflanguages
+    num2words
+    protobuf
+    pyyaml
+    strictyaml
+    termcolor
+    ufo2ft
+    vharfbuzz
+    youseedee
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "shaperglot" ];
+
+  meta = {
+    description = "Tool to test OpenType fonts for language support";
+    homepage = "https://github.com/googlefonts/shaperglot";
+    changelog = "https://github.com/googlefonts/shaperglot/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ danc86 ];
+    mainProgram = "shaperglot";
+  };
+}
diff --git a/pkgs/development/python-modules/shaperglot/default.nix b/pkgs/development/python-modules/shaperglot/default.nix
deleted file mode 100644
index 16492234750e..000000000000
--- a/pkgs/development/python-modules/shaperglot/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  gflanguages,
-  num2words,
-  protobuf,
-  pytestCheckHook,
-  pyyaml,
-  setuptools-scm,
-  setuptools,
-  strictyaml,
-  termcolor,
-  ufo2ft,
-  vharfbuzz,
-  youseedee,
-}:
-
-buildPythonPackage rec {
-  pname = "shaperglot";
-  version = "0.6.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "googlefonts";
-    repo = "shaperglot";
-    tag = "v${version}";
-    hash = "sha256-O6z7TJpC54QkqX5/G1HKSvaDYty7B9BnCQ4FpsLsEMs=";
-  };
-
-  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=75.0.0" "setuptools"
-  '';
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    gflanguages
-    num2words
-    protobuf
-    pyyaml
-    strictyaml
-    termcolor
-    ufo2ft
-    vharfbuzz
-    youseedee
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "shaperglot" ];
-
-  meta = {
-    description = "Tool to test OpenType fonts for language support";
-    homepage = "https://github.com/googlefonts/shaperglot";
-    changelog = "https://github.com/googlefonts/shaperglot/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danc86 ];
-    mainProgram = "shaperglot";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ee85c9da527..47331447e703 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1017,8 +1017,6 @@ with pkgs;
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  shaperglot = with python3Packages; toPythonApplication shaperglot;
-
   ufolint = with python3Packages; toPythonApplication ufolint;
 
   ventoy-full = ventoy.override {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0cdc0c2c4f8d..2d030d5b2702 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17514,7 +17514,7 @@ self: super: with self; {
 
   shapely = callPackage ../development/python-modules/shapely { };
 
-  shaperglot = callPackage ../development/python-modules/shaperglot { };
+  shaperglot = callPackage ../by-name/sh/shaperglot/unwrapped.nix { };
 
   shared = callPackage ../development/python-modules/shared { };
 
