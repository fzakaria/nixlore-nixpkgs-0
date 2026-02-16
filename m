From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.osc-lib: convert hack to patch
Date: Mon, 16 Feb 2026 13:52:21 +0000
Message-ID: <491043.patch.31b8e4496616@nixpkgs.nixlore.dev>
In-Reply-To: <491043@nixpkgs.nixlore.dev>
References: <491043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491043/commits/31b8e4496616b08facbf8eddba782dcf5bd9ef9c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osc-lib/default.nix        | 23 +++++++++++++------
 .../python-modules/osc-lib/fix-pyproject.diff | 18 +++++++++++++++
 2 files changed, 34 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/osc-lib/fix-pyproject.diff

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index a0f03b93ba4e..cca52eddec41 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -15,7 +15,6 @@
   stdenv,
   stestr,
   stevedore,
-  writeText,
 }:
 
 buildPythonPackage rec {
@@ -30,11 +29,9 @@ buildPythonPackage rec {
     hash = "sha256-1mMON/aVJon7t/zfYVhFpuB78b+DmOEVhvIFaTBRqfo=";
   };
 
-  postPatch = ''
-    # TODO: somehow bring this to upstreams attention
-    substituteInPlace pyproject.toml \
-      --replace-fail '"osc_lib"' '"osc_lib", "osc_lib.api", "osc_lib.cli", "osc_lib.command", "osc_lib.test", "osc_lib.tests", "osc_lib.tests.api", "osc_lib.tests.cli", "osc_lib.tests.command", "osc_lib.tests.utils", "osc_lib.utils"'
-  '';
+  patches = [
+    ./fix-pyproject.diff
+  ];
 
   env.PBR_VERSION = version;
 
@@ -79,7 +76,19 @@ buildPythonPackage rec {
       runHook postCheck
     '';
 
-  pythonImportsCheck = [ "osc_lib" ];
+  pythonImportsCheck = [
+    "osc_lib"
+    "osc_lib.api"
+    "osc_lib.cli"
+    "osc_lib.command"
+    "osc_lib.test"
+    "osc_lib.tests"
+    "osc_lib.tests.api"
+    "osc_lib.tests.cli"
+    "osc_lib.tests.command"
+    "osc_lib.tests.utils"
+    "osc_lib.utils"
+  ];
 
   meta = {
     description = "OpenStackClient Library";
diff --git a/pkgs/development/python-modules/osc-lib/fix-pyproject.diff b/pkgs/development/python-modules/osc-lib/fix-pyproject.diff
new file mode 100644
index 000000000000..3fd734b7c303
--- /dev/null
+++ b/pkgs/development/python-modules/osc-lib/fix-pyproject.diff
@@ -0,0 +1,18 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 34680b2..95f573c 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -37,10 +37,9 @@ test = [
+     "testtools>=2.2.0",  # MIT
+ ]
+ 
+-[tool.setuptools]
+-packages = [
+-    "osc_lib"
+-]
++[tool.setuptools.packages.find]
++where = ["."]
++include = ["osc_lib*"]
+ 
+ [tool.mypy]
+ show_column_numbers = true
