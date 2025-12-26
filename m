From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortls: migrate to by-name, add tests, modernize
Date: Fri, 26 Dec 2025 15:20:13 +0000
Message-ID: <474361.patch.bc658387b557@nixpkgs.nixlore.dev>
In-Reply-To: <474361@nixpkgs.nixlore.dev>
References: <474361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474361/commits/bc658387b5573ee0e249e0f3df263c121d158541
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fo/fortls/package.nix            | 60 +++++++++++++++++++
 .../tools/language-servers/fortls/default.nix | 39 ------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/fo/fortls/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/fortls/default.nix

diff --git a/pkgs/by-name/fo/fortls/package.nix b/pkgs/by-name/fo/fortls/package.nix
new file mode 100644
index 000000000000..35a934a66d74
--- /dev/null
+++ b/pkgs/by-name/fo/fortls/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "fortls";
+  version = "3.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fortran-lang";
+    repo = "fortls";
+    tag = "v${version}";
+    hash = "sha256-cUZBr+dtTFbd68z6ts4quIPp9XYMikUBrCq+icrZ1KU=";
+  };
+
+  build-system = [ python3Packages.setuptools-scm ];
+
+  dependencies = with python3Packages; [
+    json5
+    packaging
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-cov-stub
+    pytest-xdist
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  disabledTests = [
+    "test_hover"
+    "test_version_update_pypi"
+  ];
+
+  disabledTestPaths = [
+    "test/test_server.py"
+    "test/test_server_completion.py"
+    "test/test_server_definitions.py"
+    "test/test_server_diagnostics.py"
+    "test/test_server_documentation.py"
+    "test/test_server_hover.py"
+    "test/test_server_implementation.py"
+    "test/test_server_init.py"
+    "test/test_server_references.py"
+    "test/test_server_rename.py"
+    "test/test_server_signature_help.py"
+  ];
+
+  meta = {
+    description = "Fortran Language Server";
+    mainProgram = "fortls";
+    homepage = "https://github.com/fortran-lang/fortls";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+}
diff --git a/pkgs/development/tools/language-servers/fortls/default.nix b/pkgs/development/tools/language-servers/fortls/default.nix
deleted file mode 100644
index 7d6b2791a561..000000000000
--- a/pkgs/development/tools/language-servers/fortls/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  buildPythonApplication,
-  lib,
-  fetchFromGitHub,
-  setuptools-scm,
-  json5,
-  packaging,
-}:
-
-buildPythonApplication rec {
-  pname = "fortls";
-  version = "3.2.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "fortran-lang";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-cUZBr+dtTFbd68z6ts4quIPp9XYMikUBrCq+icrZ1KU=";
-  };
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [
-    json5
-    packaging
-  ];
-
-  doCheck = true;
-  checkPhase = "$out/bin/fortls --help 1>/dev/null";
-
-  meta = {
-    description = "Fortran Language Server";
-    mainProgram = "fortls";
-    homepage = "https://github.com/fortran-lang/fortls";
-    license = [ lib.licenses.mit ];
-    maintainers = [ lib.maintainers.sheepforce ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02ee980f3aab..4976c82d6101 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5856,8 +5856,6 @@ with pkgs;
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
 
-  fortls = python3.pkgs.callPackage ../development/tools/language-servers/fortls { };
-
   fortran-language-server =
     python3.pkgs.callPackage ../development/tools/language-servers/fortran-language-server
       { };
