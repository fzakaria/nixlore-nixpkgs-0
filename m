From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.pygls: 1.3.1 -> 2.0.0
Date: Wed, 11 Feb 2026 11:10:02 +0000
Message-ID: <489386.patch.706d864defbc@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/706d864defbcd20b8492bc6a921c7b5531095a5d
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jedi-language-server/default.nix          |  4 +-
 .../lsp-tree-sitter/default.nix               |  4 +-
 pkgs/development/python-modules/pygls/2.nix   | 72 -------------------
 .../python-modules/pygls/default.nix          | 72 +++++++++++++++++++
 .../python-modules/pytest-lsp/default.nix     |  4 +-
 .../python-modules/ufmt/default.nix           |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 8 files changed, 82 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pygls/2.nix
 create mode 100644 pkgs/development/python-modules/pygls/default.nix

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index 0eb0f036da42..540d92cc93f6 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -13,7 +13,7 @@
   jedi,
   lsprotocol,
   cattrs,
-  pygls_2,
+  pygls,
 
   # tests
   pytestCheckHook,
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     jedi
     lsprotocol
     cattrs
-    pygls_2
+    pygls
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/lsp-tree-sitter/default.nix b/pkgs/development/python-modules/lsp-tree-sitter/default.nix
index 262b4155713a..7ebb78b6a8bc 100644
--- a/pkgs/development/python-modules/lsp-tree-sitter/default.nix
+++ b/pkgs/development/python-modules/lsp-tree-sitter/default.nix
@@ -7,7 +7,7 @@
   colorama,
   jinja2,
   jsonschema,
-  pygls_2,
+  pygls,
   tree-sitter,
   pytestCheckHook,
 }:
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     colorama
     jinja2
     jsonschema
-    pygls_2
+    pygls
     tree-sitter
   ];
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/pygls/2.nix b/pkgs/development/python-modules/pygls/2.nix
deleted file mode 100644
index 7cde9005c746..000000000000
--- a/pkgs/development/python-modules/pygls/2.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  attrs,
-  cattrs,
-  lsprotocol,
-  websockets,
-  pytest-asyncio,
-  pytestCheckHook,
-  nix-update-script,
-}:
-
-buildPythonPackage rec {
-  pname = "pygls";
-  version = "2.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "openlawlibrary";
-    repo = "pygls";
-    tag = "v${version}";
-    hash = "sha256-dQLK18EACiN+DpWp81Vgaan0mwtifhrmH4xwkqttKvg=";
-  };
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  propagatedBuildInputs = [
-    attrs
-    cattrs
-    lsprotocol
-  ];
-
-  optional-dependencies = {
-    ws = [ websockets ];
-  };
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  # Fixes hanging tests on Darwin
-  __darwinAllowLocalNetworking = true;
-
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Darwin issue: OSError: [Errno 24] Too many open files
-    ulimit -n 1024
-  '';
-
-  pythonImportsCheck = [ "pygls" ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      # Skips pre-releases
-      "--version-regex"
-      "^v([0-9.]+)$"
-    ];
-  };
-
-  meta = {
-    description = "Pythonic generic implementation of the Language Server Protocol";
-    homepage = "https://github.com/openlawlibrary/pygls";
-    changelog = "https://github.com/openlawlibrary/pygls/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-  };
-}
diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
new file mode 100644
index 000000000000..7cde9005c746
--- /dev/null
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  attrs,
+  cattrs,
+  lsprotocol,
+  websockets,
+  pytest-asyncio,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "pygls";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openlawlibrary";
+    repo = "pygls";
+    tag = "v${version}";
+    hash = "sha256-dQLK18EACiN+DpWp81Vgaan0mwtifhrmH4xwkqttKvg=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    attrs
+    cattrs
+    lsprotocol
+  ];
+
+  optional-dependencies = {
+    ws = [ websockets ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # Fixes hanging tests on Darwin
+  __darwinAllowLocalNetworking = true;
+
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Darwin issue: OSError: [Errno 24] Too many open files
+    ulimit -n 1024
+  '';
+
+  pythonImportsCheck = [ "pygls" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      # Skips pre-releases
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Pythonic generic implementation of the Language Server Protocol";
+    homepage = "https://github.com/openlawlibrary/pygls";
+    changelog = "https://github.com/openlawlibrary/pygls/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kira-bruneau ];
+  };
+}
diff --git a/pkgs/development/python-modules/pytest-lsp/default.nix b/pkgs/development/python-modules/pytest-lsp/default.nix
index d1758b118cf6..5405a9f8d4f1 100644
--- a/pkgs/development/python-modules/pytest-lsp/default.nix
+++ b/pkgs/development/python-modules/pytest-lsp/default.nix
@@ -3,7 +3,7 @@
   fetchPypi,
   buildPythonPackage,
   hatchling,
-  pygls_2,
+  pygls,
   pytestCheckHook,
   pytest-asyncio,
   packaging,
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    pygls_2
+    pygls
     pytest-asyncio
     packaging
   ];
diff --git a/pkgs/development/python-modules/ufmt/default.nix b/pkgs/development/python-modules/ufmt/default.nix
index 47f511788994..9d1b9c633475 100644
--- a/pkgs/development/python-modules/ufmt/default.nix
+++ b/pkgs/development/python-modules/ufmt/default.nix
@@ -17,7 +17,7 @@
   usort,
 
   # optional-dependencies
-  pygls_2,
+  pygls,
   ruff-api,
 
   # tests
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    lsp = [ pygls_2 ];
+    lsp = [ pygls ];
     ruff = [ ruff-api ];
   };
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 548f5bbbe664..10d2ff773b8b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -338,6 +338,7 @@ mapAliases {
   pyflunearyou = throw "'pyflunearyou' has been renamed to/replaced by 'pyoutbreaksnearme'"; # Converted to throw 2025-10-29
   pygame_sdl2 = throw "'pygame_sdl2' has been renamed to/replaced by 'pygame-sdl2'"; # Converted to throw 2025-10-29
   PyGithub = throw "'PyGithub' has been renamed to/replaced by 'pygithub'"; # Converted to throw 2025-10-29
+  pygls_2 = pygls; # added 2026-01-05
   pyheif = throw "pyheif has been removed due to lack of upstream maintenance and breakage. Use `pillow-heif` instead."; # added 2025-09-17
   pyhiveapi = throw "'pyhiveapi' has been renamed to/replaced by 'pyhive-integration'"; # Converted to throw 2025-10-29
   pyialarmxr = throw "'pyialarmxr' has been renamed to/replaced by 'pyialarmxr-homeassistant'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a4a9c45284a..f0854d9f1692 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13490,12 +13490,10 @@ self: super: with self; {
 
   pyglossary = callPackage ../development/python-modules/pyglossary { };
 
-  pygls = pygls_1;
+  pygls = callPackage ../development/python-modules/pygls { };
 
   pygls_1 = callPackage ../development/python-modules/pygls/1.nix { };
 
-  pygls_2 = callPackage ../development/python-modules/pygls/2.nix { };
-
   pygltflib = callPackage ../development/python-modules/pygltflib { };
 
   pygmars = callPackage ../development/python-modules/pygmars { };
