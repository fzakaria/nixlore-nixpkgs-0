From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.type-infer: drop
Date: Mon, 02 Nov 2026 23:06:03 +0000
Message-ID: <582452.patch.3eaaec96c569@nixpkgs.nixlore.dev>
In-Reply-To: <582452@nixpkgs.nixlore.dev>
References: <582452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582452/commits/3eaaec96c569a90cabd73a60abfd96d6da9ddd78
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/type-infer/default.nix     | 96 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 98 deletions(-)
 delete mode 100644 pkgs/development/python-modules/type-infer/default.nix

diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
deleted file mode 100644
index 51b629f98c70..000000000000
--- a/pkgs/development/python-modules/type-infer/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  poetry-core,
-  colorlog,
-  dataclasses-json,
-  nltk,
-  numpy,
-  pandas,
-  psutil,
-  py3langid,
-  pytestCheckHook,
-  python-dateutil,
-  standard-imghdr,
-  standard-sndhdr,
-  scipy,
-  toml,
-}:
-let
-  testNltkData = nltk.dataDir (d: [
-    d.punkt
-    d.punkt-tab
-    d.stopwords
-  ]);
-
-  version = "0.0.26";
-  tag = "v${version}";
-in
-buildPythonPackage {
-  pname = "type-infer";
-  inherit version;
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mindsdb";
-    repo = "type_infer";
-    inherit tag;
-    hash = "sha256-6zfe9C/werr2CbF//UuzuvP2fpwOVRy4VIlGE8UgY0o=";
-  };
-
-  patches = [
-    # https://github.com/mindsdb/type_infer/pull/83
-    (fetchpatch {
-      url = "https://github.com/mindsdb/type_infer/commit/d09f88d5ddbe55125b1fff4506b03165d019d88b.patch";
-      hash = "sha256-wNBzb+RxoZC8zn5gdOrtJeXJIIH3DTt1gTZfgN/WnQQ=";
-    })
-  ];
-
-  pythonRelaxDeps = [
-    "psutil"
-    "py3langid"
-    "numpy"
-  ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    colorlog
-    dataclasses-json
-    nltk
-    numpy
-    pandas
-    psutil
-    py3langid
-    python-dateutil
-    scipy
-    standard-imghdr
-    standard-sndhdr
-    toml
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # test hangs
-    "test_1_stack_overflow_survey"
-  ];
-
-  # Package import requires NLTK data to be downloaded
-  # It is the only way to set NLTK_DATA environment variable,
-  # so that it is available in pythonImportsCheck
-  env.NLTK_DATA = testNltkData;
-  pythonImportsCheck = [ "type_infer" ];
-
-  meta = {
-    changelog = "https://github.com/mindsdb/type_infer/releases/tag/${tag}";
-    description = "Automated type inference for Machine Learning pipelines";
-    homepage = "https://github.com/mindsdb/type_infer";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 70d6b8cc3de4..fbd4d9f42cd8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -808,6 +808,7 @@ mapAliases {
   tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
   twitter = throw "'twitter' has been removed because it was archived upstream"; # Added 2026-09-06
+  type-infer = throw "'type-infer' has been removed because it was unmaintained upstream"; # Added 2026-11-02
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
   typedmonarchmoney = throw "'typedmonarchmoney' was removed because Home Assistant switched to 'monarchmoneycommunity'"; # added 2026-08-05
   typer-slim = warnAlias "typer-slim was an alias package of typer that only depended on it and has been removed." typer; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1843bb3c5e4e..9eec9cad4c90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21524,8 +21524,6 @@ self: super: with self; {
 
   ty = callPackage ../development/python-modules/ty { inherit (pkgs) ty; };
 
-  type-infer = callPackage ../development/python-modules/type-infer { };
-
   typechecks = callPackage ../development/python-modules/typechecks { };
 
   typecode = callPackage ../development/python-modules/typecode { };
