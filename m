From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.typical: drop
Date: Fri, 28 Nov 2025 09:57:49 +0000
Message-ID: <465897.patch.69563e01e3fc@nixpkgs.nixlore.dev>
In-Reply-To: <465897@nixpkgs.nixlore.dev>
References: <465897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465897/commits/69563e01e3fc497f94464d85e445b45380f52cc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken [1] and has been archived upstream [2].

[1] https://hydra.nixos.org/build/314267018
[2] https://github.com/seandstewart/typical

(cherry picked from commit bbf69abd11dca1cb51789ef159acbe68b6201534)
---
 .../python-modules/typical/default.nix        | 82 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 84 deletions(-)
 delete mode 100644 pkgs/development/python-modules/typical/default.nix

diff --git a/pkgs/development/python-modules/typical/default.nix b/pkgs/development/python-modules/typical/default.nix
deleted file mode 100644
index 6c59fb927ef5..000000000000
--- a/pkgs/development/python-modules/typical/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fastjsonschema,
-  fetchFromGitHub,
-  future-typing,
-  inflection,
-  orjson,
-  pandas,
-  pendulum,
-  poetry-core,
-  pydantic,
-  pytestCheckHook,
-  pythonOlder,
-  sqlalchemy,
-  ujson,
-}:
-
-buildPythonPackage rec {
-  pname = "typical";
-  version = "2.9.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.10";
-
-  src = fetchFromGitHub {
-    owner = "seandstewart";
-    repo = "typical";
-    tag = "v${version}";
-    hash = "sha256-RS4hJ7NufClroRPRO3EyHwDaMgg0s0F7D/mqcBr8O18=";
-  };
-
-  pythonRelaxDeps = [ "pendulum" ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    fastjsonschema
-    future-typing
-    inflection
-    orjson
-    pendulum
-    ujson
-  ];
-
-  nativeCheckInputs = [
-    pandas
-    pydantic
-    pytestCheckHook
-    sqlalchemy
-  ];
-
-  disabledTests = [
-    # ConstraintValueError: Given value <{'key...
-    "test_tagged_union_validate"
-    # TypeError: 'NoneType' object cannot be interpreted as an integer
-    "test_ujson"
-    # Failed: DID NOT RAISE <class 'ValueError'>
-    "test_invalid_path"
-    # AssertionError
-    "test_primitive"
-    "test_tojson"
-    "test_transmute_simple"
-  ];
-
-  disabledTestPaths = [
-    # We don't care about benchmarks
-    "benchmark/"
-    # Tests are failing on Hydra
-    "tests/mypy/test_mypy.py"
-  ];
-
-  pythonImportsCheck = [ "typic" ];
-
-  meta = with lib; {
-    description = "Python library for runtime analysis, inference and validation of Python types";
-    homepage = "https://python-typical.org/";
-    changelog = "https://github.com/seandstewart/typical/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kfollesdal ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c0cc27b3c927..4b30496608f2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -478,6 +478,7 @@ mapAliases {
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
   types-typed-ast = throw "types-typed-ast was removed because so was typed-ast"; # added 2025-05-24
   typesystem = throw "'typesystem' has been removed as it was broken, unmaintained, and archived upstream"; # Added 2025-11-27
+  typical = throw "'typical' has been removed as it was broken and archived upstream"; # Added 2025-11-27
   uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11
   ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
   unicode-slugify = throw "'unicode-slugify' has been removed becaues it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 974fac443dad..9d33829d4446 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19689,8 +19689,6 @@ self: super: with self; {
 
   typeshed-client = callPackage ../development/python-modules/typeshed-client { };
 
-  typical = callPackage ../development/python-modules/typical { };
-
   typing = null;
 
   typing-extensions = callPackage ../development/python-modules/typing-extensions { };
