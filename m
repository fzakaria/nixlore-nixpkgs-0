From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djvulibre-python: rename from djvulibre-python, fix metadata
Date: Thu, 06 Aug 2026 17:29:13 +0000
Message-ID: <549941.patch.161f845f456f@nixpkgs.nixlore.dev>
In-Reply-To: <549941@nixpkgs.nixlore.dev>
References: <549941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549941/commits/161f845f456f45638e169de9db95a6cfb830073b
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrodjvu/package.nix          |  2 +-
 .../djvulibre-python/default.nix              | 57 +++++++++++++++++++
 .../python-djvulibre/default.nix              | 57 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 61 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/development/python-modules/djvulibre-python/default.nix
 delete mode 100644 pkgs/development/python-modules/python-djvulibre/default.nix

diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
index d06e2710d837..58736a4731a1 100644
--- a/pkgs/by-name/oc/ocrodjvu/package.nix
+++ b/pkgs/by-name/oc/ocrodjvu/package.nix
@@ -42,7 +42,7 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; [
     lxml
-    python-djvulibre
+    djvulibre-python
     pyicu
     html5lib
   ];
diff --git a/pkgs/development/python-modules/djvulibre-python/default.nix b/pkgs/development/python-modules/djvulibre-python/default.nix
new file mode 100644
index 000000000000..b5212124bfda
--- /dev/null
+++ b/pkgs/development/python-modules/djvulibre-python/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  djvulibre,
+  setuptools,
+  ghostscript_headless,
+  pkg-config,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "djvulibre-python";
+  version = "0.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FriedrichFroebel";
+    repo = "python-djvulibre";
+    tag = version;
+    hash = "sha256-ntDRntNxVchZm+i+qBbiZlfHAXJRKMin9Hi+BoJQjTM=";
+  };
+
+  build-system = [
+    cython
+    djvulibre
+    ghostscript_headless
+    pkg-config
+    setuptools
+  ];
+
+  dependencies = [
+    djvulibre
+    ghostscript_headless
+  ];
+
+  preCheck = ''
+    rm -rf djvu
+    rm -rf tests/examples
+  '';
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  unittestFlagsArray = [
+    "tests"
+    "-v"
+  ];
+
+  meta = {
+    description = "Python support for the DjVu image format";
+    homepage = "https://github.com/FriedrichFroebel/python-djvulibre";
+    license = lib.licenses.gpl2Only;
+    changelog = "https://github.com/FriedrichFroebel/python-djvulibre/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ dansbandit ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
deleted file mode 100644
index 4af980332d64..000000000000
--- a/pkgs/development/python-modules/python-djvulibre/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  cython,
-  djvulibre,
-  setuptools,
-  ghostscript_headless,
-  pkg-config,
-  unittestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "python-djvulibre";
-  version = "0.9.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "FriedrichFroebel";
-    repo = "python-djvulibre";
-    tag = version;
-    hash = "sha256-ntDRntNxVchZm+i+qBbiZlfHAXJRKMin9Hi+BoJQjTM=";
-  };
-
-  build-system = [
-    cython
-    djvulibre
-    ghostscript_headless
-    pkg-config
-    setuptools
-  ];
-
-  dependencies = [
-    djvulibre
-    ghostscript_headless
-  ];
-
-  preCheck = ''
-    rm -rf djvu
-    rm -rf tests/examples
-  '';
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  unittestFlagsArray = [
-    "tests"
-    "-v"
-  ];
-
-  meta = {
-    description = "Python support for the DjVu image format";
-    homepage = "https://github.com/FriedrichFroebel/python-djvulibre";
-    license = lib.licenses.gpl2Only;
-    changelog = "https://github.com/FriedrichFroebel/python-djvulibre/releases/tag/${src.tag}";
-    maintainers = with lib.maintainers; [ dansbandit ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 481312f74492..fa116838d782 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -561,6 +561,7 @@ mapAliases {
   python-aodhclient = aodhclient; # added 2026-07-28
   python-bring-api = throw "python-bring-api was removed because Home Assistant switched to bring-api"; # added 2025-10-03
   python-clementine-remote = throw "'python-clementine-remote' was removed because Home Assistant dropped the integration"; # Added 2026-06-04
+  python-djvulibre = djvulibre-python; # Added 2026-08-07
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
   python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
   python-jsonrpc-server = throw "python-jsonrpc-server has been removed because it was no longer used by anything"; # added 2025-11-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fe6dafdf612..52371fad27cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4960,6 +4960,8 @@ self: super: with self; {
 
   djoser = callPackage ../development/python-modules/djoser { };
 
+  djvulibre-python = callPackage ../development/python-modules/djvulibre-python { };
+
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
   dlib = callPackage ../development/python-modules/dlib { inherit (pkgs) dlib; };
@@ -16524,8 +16526,6 @@ self: super: with self; {
 
   python-discovery = callPackage ../development/python-modules/python-discovery { };
 
-  python-djvulibre = callPackage ../development/python-modules/python-djvulibre { };
-
   python-docs-theme = callPackage ../development/python-modules/python-docs-theme { };
 
   python-docx = callPackage ../development/python-modules/python-docx { };
