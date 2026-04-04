From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pricehist: move from 'pkgs/by-name'
Date: Sat, 04 Apr 2026 23:48:36 +0000
Message-ID: <506791.patch.65fac803f61a@nixpkgs.nixlore.dev>
In-Reply-To: <506791@nixpkgs.nixlore.dev>
References: <506791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506791/commits/65fac803f61a14ec924bdef522b769b98679ed9a
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pricehist/package.nix         | 44 ----------------
 .../python-modules/pricehist/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/pr/pricehist/package.nix
 create mode 100644 pkgs/development/python-modules/pricehist/default.nix

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
deleted file mode 100644
index 498227b709c7..000000000000
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitLab,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "pricehist";
-  version = "1.4.14";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    owner = "chrisberkhout";
-    repo = "pricehist";
-    tag = finalAttrs.version;
-    hash = "sha256-BnyoSYVjs2odnOzSpvgMF860PDkz7tPNnM0s3Fep5G0=";
-  };
-
-  pythonRelaxDeps = [ "lxml" ];
-
-  dependencies = with python3Packages; [
-    requests
-    lxml
-    cssselect
-    curlify
-  ];
-
-  build-system = with python3Packages; [
-    poetry-core
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    responses
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "Command-line tool for fetching and formatting historical price data, with support for multiple data sources and output formats";
-    homepage = "https://gitlab.com/chrisberkhout/pricehist";
-    license = lib.licenses.mit;
-    mainProgram = "pricehist";
-  };
-})
diff --git a/pkgs/development/python-modules/pricehist/default.nix b/pkgs/development/python-modules/pricehist/default.nix
new file mode 100644
index 000000000000..2f46f477fac9
--- /dev/null
+++ b/pkgs/development/python-modules/pricehist/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitLab,
+  buildPythonPackage,
+  cssselect,
+  curlify,
+  lxml,
+  poetry-core,
+  pytest-mock,
+  pytestCheckHook,
+  requests,
+  responses,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pricehist";
+  version = "1.4.14";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "chrisberkhout";
+    repo = "pricehist";
+    tag = finalAttrs.version;
+    hash = "sha256-BnyoSYVjs2odnOzSpvgMF860PDkz7tPNnM0s3Fep5G0=";
+  };
+
+  pythonRelaxDeps = [ "lxml" ];
+
+  dependencies = [
+    requests
+    lxml
+    cssselect
+    curlify
+  ];
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    responses
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Command-line tool for fetching and formatting historical price data, with support for multiple data sources and output formats";
+    homepage = "https://gitlab.com/chrisberkhout/pricehist";
+    license = lib.licenses.mit;
+    mainProgram = "pricehist";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 361b7833be50..a194b7e9b079 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12799,6 +12799,8 @@ self: super: with self; {
 
   price-parser = callPackage ../development/python-modules/price-parser { };
 
+  pricehist = callPackage ../development/python-modules/pricehist { };
+
   primecountpy = callPackage ../development/python-modules/primecountpy { };
 
   primepy = callPackage ../development/python-modules/primepy { };
