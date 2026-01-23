From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] python3Packages.twine: migrate to by-name
Date: Fri, 23 Jan 2026 01:29:00 +0000
Message-ID: <482889.patch.6d9e7713eea3@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/6d9e7713eea3f72e4e4e1be186777998c15acfb0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twine/package.nix             |  5 ++
 pkgs/by-name/tw/twine/unwrapped.nix           | 66 +++++++++++++++++++
 .../python-modules/twine/default.nix          | 66 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 72 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/tw/twine/package.nix
 create mode 100644 pkgs/by-name/tw/twine/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/twine/default.nix

diff --git a/pkgs/by-name/tw/twine/package.nix b/pkgs/by-name/tw/twine/package.nix
new file mode 100644
index 000000000000..2c44a0100523
--- /dev/null
+++ b/pkgs/by-name/tw/twine/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.twine
diff --git a/pkgs/by-name/tw/twine/unwrapped.nix b/pkgs/by-name/tw/twine/unwrapped.nix
new file mode 100644
index 000000000000..6082e3384240
--- /dev/null
+++ b/pkgs/by-name/tw/twine/unwrapped.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  id,
+  keyring,
+  packaging,
+  pkginfo,
+  readme-renderer,
+  requests,
+  requests-toolbelt,
+  rich,
+  rfc3986,
+  setuptools,
+  setuptools-scm,
+  urllib3,
+  build,
+  pretend,
+  pytest-socket,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "twine";
+  version = "6.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5e0NL9cMmVl3Dc5RyPOciUXFdOGBc6e4GALatRtLdc8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    id
+    keyring
+    packaging
+    pkginfo
+    readme-renderer
+    requests
+    requests-toolbelt
+    rfc3986
+    rich
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    build
+    pretend
+    pytest-socket
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "twine" ];
+
+  meta = {
+    description = "Collection of utilities for interacting with PyPI";
+    mainProgram = "twine";
+    homepage = "https://github.com/pypa/twine";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/twine/default.nix b/pkgs/development/python-modules/twine/default.nix
deleted file mode 100644
index 6082e3384240..000000000000
--- a/pkgs/development/python-modules/twine/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  id,
-  keyring,
-  packaging,
-  pkginfo,
-  readme-renderer,
-  requests,
-  requests-toolbelt,
-  rich,
-  rfc3986,
-  setuptools,
-  setuptools-scm,
-  urllib3,
-  build,
-  pretend,
-  pytest-socket,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "twine";
-  version = "6.2.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5e0NL9cMmVl3Dc5RyPOciUXFdOGBc6e4GALatRtLdc8=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    id
-    keyring
-    packaging
-    pkginfo
-    readme-renderer
-    requests
-    requests-toolbelt
-    rfc3986
-    rich
-    urllib3
-  ];
-
-  nativeCheckInputs = [
-    build
-    pretend
-    pytest-socket
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "twine" ];
-
-  meta = {
-    description = "Collection of utilities for interacting with PyPI";
-    mainProgram = "twine";
-    homepage = "https://github.com/pypa/twine";
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47331447e703..a8448c8aaa30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1284,8 +1284,6 @@ with pkgs;
   };
   termite-unwrapped = callPackage ../applications/terminal-emulators/termite { };
 
-  twine = with python3Packages; toPythonApplication twine;
-
   inherit (callPackages ../development/tools/ammonite { })
     ammonite_2_12
     ammonite_2_13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d030d5b2702..5d7a3a3d799a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19741,7 +19741,7 @@ self: super: with self; {
 
   twill = callPackage ../development/python-modules/twill { };
 
-  twine = callPackage ../development/python-modules/twine { };
+  twine = callPackage ../by-name/tw/twine/unwrapped.nix { };
 
   twinkly-client = callPackage ../development/python-modules/twinkly-client { };
 
