From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.typer: 0.21.2 -> 0.22.0, drop typer-slim
Date: Mon, 16 Feb 2026 14:40:12 +0000
Message-ID: <491060.patch.a0e9ccda213d@nixpkgs.nixlore.dev>
In-Reply-To: <491060@nixpkgs.nixlore.dev>
References: <491060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491060/commits/a0e9ccda213d13f5ca48c272233c18b2e789163c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As upstream writes on pypi [1]:

This package, typer-slim, does nothing other than depend on typer.

1: https://pypi.org/project/typer-slim/

Diff: fastapi/typer@0.21.2...0.22.0

Changelog: https://github.com/tiangolo/typer/releases/tag/0.22.0
---
 pkgs/by-name/jj/jj-pre-push/package.nix       |  7 +-
 .../sphinx-autodoc2/default.nix               |  3 +-
 .../python-modules/typer-injector/default.nix |  9 +-
 .../python-modules/typer-slim/default.nix     | 90 -------------------
 .../python-modules/typer/default.nix          | 88 +++++++++++++++---
 .../python-modules/weasel/default.nix         |  9 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 8 files changed, 98 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/development/python-modules/typer-slim/default.nix

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index 9b5d9c11c3a7..375a201bbda3 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -21,6 +21,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-dZrZjzygT6Q7jIPkasYgJ2uN3eyPQXsg0opksookLYI=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "typer-slim" "typer"
+  '';
+
   build-system = [
     python3Packages.uv-build
   ];
@@ -28,7 +33,7 @@ python3Packages.buildPythonApplication rec {
   dependencies =
     with python3Packages;
     [
-      typer-slim
+      typer
     ]
     ++ lib.optionals withPrecommit [ pre-commit ];
 
diff --git a/pkgs/development/python-modules/sphinx-autodoc2/default.nix b/pkgs/development/python-modules/sphinx-autodoc2/default.nix
index a0cf4db57cab..4607a2f13ffa 100644
--- a/pkgs/development/python-modules/sphinx-autodoc2/default.nix
+++ b/pkgs/development/python-modules/sphinx-autodoc2/default.nix
@@ -47,8 +47,7 @@ buildPythonPackage (finalAttrs: {
 
     # cli deps
     typer
-  ]
-  ++ typer.optional-dependencies.standard;
+  ];
 
   preCheck = ''
     # make sphinx_path an alias of pathlib.Path, since sphinx_path was removed in Sphinx v7.2.0
diff --git a/pkgs/development/python-modules/typer-injector/default.nix b/pkgs/development/python-modules/typer-injector/default.nix
index 109ae7c7b796..b65096ff5aa6 100644
--- a/pkgs/development/python-modules/typer-injector/default.nix
+++ b/pkgs/development/python-modules/typer-injector/default.nix
@@ -5,7 +5,7 @@
   hatchling,
   lib,
   pytestCheckHook,
-  typer-slim,
+  typer,
 }:
 
 buildPythonPackage rec {
@@ -20,13 +20,18 @@ buildPythonPackage rec {
     hash = "sha256-nwEYFw+4jeF/SoaZWR51VWRezqBFjGoLiVgJWdPNoIk=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "typer-slim" "typer"
+  '';
+
   build-system = [
     hatch-vcs
     hatchling
   ];
 
   dependencies = [
-    typer-slim
+    typer
   ];
 
   pythonImportsCheck = [ "typer_injector" ];
diff --git a/pkgs/development/python-modules/typer-slim/default.nix b/pkgs/development/python-modules/typer-slim/default.nix
deleted file mode 100644
index d39dd3b45ff1..000000000000
--- a/pkgs/development/python-modules/typer-slim/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  pdm-backend,
-
-  # dependencies
-  annotated-doc,
-  click,
-
-  # optional-dependencies
-  rich,
-  shellingham,
-
-  # tests
-  pytest-xdist,
-  pytestCheckHook,
-  writableTmpDirAsHomeHook,
-  procps,
-}:
-
-buildPythonPackage rec {
-  pname = "typer-slim";
-  version = "0.21.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "fastapi";
-    repo = "typer";
-    tag = version;
-    hash = "sha256-VvCd2Csn9v15RAQSdgayl16oQfxyDSge925jJOTbVuw=";
-  };
-
-  postPatch = ''
-    for f in $(find tests -type f -print); do
-      # replace `sys.executable -m coverage run` with `sys.executable`
-      sed -z -i 's/"-m",\n\?\s*"coverage",\n\?\s*"run",//g' "$f"
-    done
-  '';
-
-  env.TIANGOLO_BUILD_PACKAGE = "typer-slim";
-
-  build-system = [ pdm-backend ];
-
-  dependencies = [
-    annotated-doc
-    click
-  ];
-
-  optional-dependencies = {
-    standard = [
-      rich
-      shellingham
-    ];
-  };
-
-  nativeCheckInputs = [
-    pytest-xdist
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ]
-  ++ lib.concatAttrValues optional-dependencies
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    procps
-  ];
-
-  disabledTests = [
-    "test_scripts"
-    # Likely related to https://github.com/sarugaku/shellingham/issues/35
-    # fails also on Linux
-    "test_show_completion"
-    "test_install_completion"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    "test_install_completion"
-  ];
-
-  pythonImportsCheck = [ "typer" ];
-
-  meta = {
-    description = "Library for building CLI applications";
-    homepage = "https://typer.tiangolo.com/";
-    changelog = "https://github.com/tiangolo/typer/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ winpat ];
-  };
-}
diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 6e1daa7b91e0..762e0eb447d8 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -1,20 +1,84 @@
 {
   lib,
-  mkPythonMetaPackage,
-  typer-slim,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pdm-backend,
+
+  # dependencies
+  annotated-doc,
+  click,
+
+  # optional-dependencies
+  rich,
+  shellingham,
+
+  # tests
+  pytest-xdist,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+  procps,
 }:
 
-mkPythonMetaPackage {
+buildPythonPackage rec {
   pname = "typer";
-  inherit (typer-slim) version optional-dependencies;
-  dependencies = [ typer-slim ] ++ typer-slim.optional-dependencies.standard;
+  version = "0.22.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fastapi";
+    repo = "typer";
+    tag = version;
+    hash = "sha256-XwfvMtDyBKim3e3kmRZa3G6r1k9jmurwbuVmpyLG/Z0=";
+  };
+
+  postPatch = ''
+    for f in $(find tests -type f -print); do
+      # replace `sys.executable -m coverage run` with `sys.executable`
+      sed -z -i 's/"-m",\n\?\s*"coverage",\n\?\s*"run",//g' "$f"
+    done
+  '';
+
+  env.TIANGOLO_BUILD_PACKAGE = "typer";
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    annotated-doc
+    click
+    rich
+    shellingham
+  ];
+
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    procps
+  ];
+
+  disabledTests = [
+    "test_scripts"
+    # Likely related to https://github.com/sarugaku/shellingham/issues/35
+    # fails also on Linux
+    "test_show_completion"
+    "test_install_completion"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    "test_install_completion"
+  ];
+
+  pythonImportsCheck = [ "typer" ];
+
   meta = {
-    inherit (typer-slim.meta)
-      changelog
-      description
-      homepage
-      license
-      maintainers
-      ;
+    description = "Library for building CLI applications";
+    homepage = "https://typer.tiangolo.com/";
+    changelog = "https://github.com/tiangolo/typer/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ winpat ];
   };
 }
diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index aedf6e86ea44..fb4b108a66bf 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -14,7 +14,7 @@
   requests,
   smart-open,
   srsly,
-  typer-slim,
+  typer,
   wasabi,
 
   # tests
@@ -33,6 +33,11 @@ buildPythonPackage rec {
     hash = "sha256-Xd7cJlUi/a8gwtnuO9wqZiHT1xVMbp6V6Ha+Kyr4tFE=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail "typer-slim" "typer"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -43,7 +48,7 @@ buildPythonPackage rec {
     requests
     smart-open
     srsly
-    typer-slim
+    typer
     wasabi
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8721a8753cd0..11f124e7d701 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -539,6 +539,7 @@ mapAliases {
   tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
+  typer-slim = warnAlias "typer-slim was an alias package of typer that only depended on it and has been removed." typer; # added 2026-02-16
   types-typed-ast = throw "types-typed-ast was removed because so was typed-ast"; # added 2025-05-24
   typesentry = throw "typesentry was removed because it was broken and unmaintained"; # added 2026-02-02
   typesystem = throw "'typesystem' has been removed as it was broken, unmaintained, and archived upstream"; # Added 2025-11-27
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4914e8bfc734..bf4d7f0b354a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19593,8 +19593,6 @@ self: super: with self; {
 
   typer-shell = callPackage ../development/python-modules/typer-shell { };
 
-  typer-slim = callPackage ../development/python-modules/typer-slim { };
-
   types-aiobotocore = callPackage ../development/python-modules/types-aiobotocore { };
 
   inherit (callPackage ../development/python-modules/types-aiobotocore-packages { })
