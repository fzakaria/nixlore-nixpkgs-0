From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mindsdb-evaluator: drop
Date: Mon, 02 Nov 2026 23:06:01 +0000
Message-ID: <582452.patch.50c7cc8e09aa@nixpkgs.nixlore.dev>
In-Reply-To: <582452@nixpkgs.nixlore.dev>
References: <582452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582452/commits/50c7cc8e09aa02632785e1cfd38eb6c29948a09a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mindsdb-evaluator/default.nix             | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mindsdb-evaluator/default.nix

diff --git a/pkgs/development/python-modules/mindsdb-evaluator/default.nix b/pkgs/development/python-modules/mindsdb-evaluator/default.nix
deleted file mode 100644
index b31f3bd509be..000000000000
--- a/pkgs/development/python-modules/mindsdb-evaluator/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  dataprep-ml,
-  numpy,
-  pandas,
-  scikit-learn,
-  type-infer,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "mindsdb-evaluator";
-  version = "0.0.21";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mindsdb";
-    repo = "mindsdb_evaluator";
-    tag = "v${version}";
-    hash = "sha256-eUdGtHLbI6T7HsUqkVkTp040pbq7qVzgaldQxPAzjTc=";
-  };
-
-  build-system = [ poetry-core ];
-
-  pythonRelaxDeps = [
-    "dataprep-ml"
-    "numpy"
-    "scikit-learn"
-  ];
-
-  dependencies = [
-    dataprep-ml
-    numpy
-    pandas
-    scikit-learn
-    type-infer
-  ];
-
-  pythonImportsCheck = [ "mindsdb_evaluator" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  meta = {
-    changelog = "https://github.com/mindsdb/mindsdb_evaluator/releases/tag/${src.tag}";
-    description = "Model evaluation for Machine Learning pipelines";
-    homepage = "https://github.com/mindsdb/mindsdb_evaluator";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c5d876c2178e..3e438c845776 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -428,6 +428,7 @@ mapAliases {
   memory_profiler = throw "'memory_profiler' has been renamed to/replaced by 'memory-profiler'"; # Converted to throw 2025-10-29
   mesa = throw "python3Packages.mesa has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   mesonpep517 = throw "'mesonpep517' has been removed as it was broken and unmaintained."; # added 2025-11-08
+  mindsdb-evaluator = throw "'mindsdb-evaluator' has been removed as it was unmaintained upstream"; # added 2026-11-02
   minikerberos-bad = throw "'minikerberos-bad' has been renamed to/replaced by 'kerbad'"; # added 2025-11-06
   mir_eval = throw "'mir_eval' has been renamed to/replaced by 'mir-eval'"; # Converted to throw 2025-10-29
   mistune_2_0 = throw "'mistune_2_0' has been renamed to/replaced by 'mistune'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f83ed1005eb..496fc2593b25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10952,8 +10952,6 @@ self: super: with self; {
 
   minari = callPackage ../development/python-modules/minari { };
 
-  mindsdb-evaluator = callPackage ../development/python-modules/mindsdb-evaluator { };
-
   minexr = callPackage ../development/python-modules/minexr { };
 
   miniaudio = callPackage ../development/python-modules/miniaudio { };
