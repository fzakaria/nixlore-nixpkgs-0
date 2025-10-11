From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.elegy: drop
Date: Sat, 11 Oct 2025 19:20:49 +0000
Message-ID: <451092.patch.5708c68c2584@nixpkgs.nixlore.dev>
In-Reply-To: <451092@nixpkgs.nixlore.dev>
References: <451092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451092/commits/5708c68c25842413066e679dd1aad34569b46315
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../python-modules/elegy/default.nix          | 100 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 1 insertion(+), 102 deletions(-)
 delete mode 100644 pkgs/development/python-modules/elegy/default.nix

diff --git a/pkgs/development/python-modules/elegy/default.nix b/pkgs/development/python-modules/elegy/default.nix
deleted file mode 100644
index 08e93d47802d..000000000000
--- a/pkgs/development/python-modules/elegy/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  cloudpickle,
-  deepdish,
-  deepmerge,
-  dm-haiku,
-  fetchFromGitHub,
-  fetchpatch,
-  jaxlib,
-  poetry-core,
-  pytestCheckHook,
-  pythonOlder,
-  pyyaml,
-  sh,
-  tables,
-  tabulate,
-  tensorboardx,
-  tensorflow,
-  toolz,
-  torch,
-  treex,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "elegy";
-  version = "0.8.6";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "poets-ai";
-    repo = "elegy";
-    tag = version;
-    hash = "sha256-FZmLriYhsX+zyQKCtCjbOy6MH+AvjzHRNUyaDSXGlLI=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "use-poetry-core.patch";
-      url = "https://github.com/poets-ai/elegy/commit/0ed472882f470ed9eb7a63b8a537ffabe7e19aa7.patch";
-      hash = "sha256-nO/imHo7tEsiZh+64CF/M4eXQ1so3IunVhv8CvYP1ks=";
-    })
-  ];
-
-  # The cloudpickle constraint is too strict. wandb is marked as an optional
-  # dependency but `buildPythonPackage` doesn't seem to respect that setting.
-  # Python constraint: https://github.com/poets-ai/elegy/issues/244
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'python = ">=3.7,<3.10"' 'python = ">=3.7"' \
-      --replace 'cloudpickle = "^1.5.0"' 'cloudpickle = "*"' \
-      --replace 'wandb = { version = "^0.12.10", optional = true }' ""
-  '';
-
-  nativeBuildInputs = [ poetry-core ];
-
-  buildInputs = [ jaxlib ];
-
-  propagatedBuildInputs = [
-    cloudpickle
-    deepdish
-    deepmerge
-    dm-haiku
-    pyyaml
-    tables
-    tabulate
-    tensorboardx
-    toolz
-    treex
-    typing-extensions
-  ];
-
-  pythonImportsCheck = [ "elegy" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    sh
-    tensorflow
-    torch
-  ];
-
-  disabledTests = [
-    # Fails with `Could not find compiler for platform Host: NOT_FOUND: could not find registered compiler for platform Host -- check target linkage`.
-    # Runs fine in docker with Ubuntu 22.04. I suspect the issue is the sandboxing in `nixpkgs` but not sure.
-    "test_saved_model_poly"
-    # AttributeError: module 'jax' has no attribute 'tree_multimap'
-    "DataLoaderTestCase"
-  ];
-
-  meta = with lib; {
-    description = "Neural Networks framework based on Jax inspired by Keras and Haiku";
-    homepage = "https://github.com/poets-ai/elegy";
-    changelog = "https://github.com/poets-ai/elegy/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ndl ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0521f9bc947b..ef1478fcfe39 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -247,6 +247,7 @@ mapAliases {
   enhancements = throw "enhancements is unmaintained upstream and has therefore been removed"; # added 2023-10-27
   enum-compat = throw "enum-compat is a virtual package providing enum34, which does not do anything since Python 3.4"; # added 2025-02-15
   enum34 = throw "enum34 is no longer needed since Python 3.4"; # added 2025-03-06
+  elegy = throw "elegy has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
   eris = throw "eris has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   et_xmlfile = et-xmlfile; # added 2023-10-16
   etebase-server = throw "pkgs.python3.etebase-server has been removed, use pkgs.etebase-server"; # added 2024-07-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f5db002b880..e7d1eb23f942 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4665,8 +4665,6 @@ self: super: with self; {
 
   electrum-ecc = callPackage ../development/python-modules/electrum-ecc { };
 
-  elegy = callPackage ../development/python-modules/elegy { };
-
   elementpath = callPackage ../development/python-modules/elementpath { };
 
   elevate = callPackage ../development/python-modules/elevate { };
