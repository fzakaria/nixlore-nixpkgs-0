From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pricehist: migrate to by-name
Date: Wed, 23 Jul 2025 14:06:21 +0000
Message-ID: <427757.patch.bb704e81aa03@nixpkgs.nixlore.dev>
In-Reply-To: <427757@nixpkgs.nixlore.dev>
References: <427757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427757/commits/bb704e81aa0399b156a6fb4c120d024eb4c32bda
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pricehist: refactor package definitions and meta

pricehist: add suggested changes
---
 pkgs/by-name/pr/pricehist/package.nix | 43 ++++++++++++++++++++++
 pkgs/tools/misc/pricehist/default.nix | 51 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 43 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/pr/pricehist/package.nix
 delete mode 100644 pkgs/tools/misc/pricehist/default.nix

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
new file mode 100644
index 000000000000..16a5c29fc227
--- /dev/null
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pricehist";
+  version = "1.4.7";
+  format = "pyproject";
+
+  src = fetchFromGitLab {
+    owner = "chrisberkhout";
+    repo = "pricehist";
+    tag = version;
+    hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
+  };
+
+  dependencies = with python3Packages; [
+    requests
+    lxml
+    cssselect
+    curlify
+  ];
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  nativeCheckInputs = with python3Packages; [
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
+    maintainers = with lib.maintainers; [ chrpinedo ];
+  };
+}
diff --git a/pkgs/tools/misc/pricehist/default.nix b/pkgs/tools/misc/pricehist/default.nix
deleted file mode 100644
index cf5eb82a00ec..000000000000
--- a/pkgs/tools/misc/pricehist/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitLab,
-  requests,
-  lxml,
-  cssselect,
-  curlify,
-  poetry-core,
-  pytest-mock,
-  responses,
-  pytestCheckHook,
-}:
-
-buildPythonApplication rec {
-  pname = "pricehist";
-  version = "1.4.7";
-  format = "pyproject";
-
-  src = fetchFromGitLab {
-    owner = "chrisberkhout";
-    repo = "pricehist";
-    rev = version;
-    hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    lxml
-    cssselect
-    curlify
-    poetry-core
-  ];
-
-  nativeBuildInputs = [
-  ];
-
-  nativeCheckInputs = [
-    responses
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "Command-line tool for fetching and formatting historical price data, with support for multiple data sources and output formats";
-    homepage = "https://gitlab.com/chrisberkhout/pricehist";
-    license = licenses.mit;
-    mainProgram = "pricehist";
-    maintainers = with maintainers; [ chrpinedo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f4de0910ec4..f66b69534fd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1125,8 +1125,6 @@ with pkgs;
     withUsdView = true;
   };
 
-  pricehist = python3Packages.callPackage ../tools/misc/pricehist { };
-
   py7zr = with python3Packages; toPythonApplication py7zr;
 
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
