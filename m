From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] python3Packages.claripy: remove
Date: Thu, 20 Aug 2026 23:03:15 +0000
Message-ID: <554851.patch.aca174897055@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/aca174897055d07fdf54af324dfcb7ea5ecc23f6
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Angr 10 bundles its Rust solver implementation as angr.claripy. Leave a migration error for the removed standalone package.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/claripy/default.nix        | 52 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/claripy/default.nix

diff --git a/pkgs/development/python-modules/claripy/default.nix b/pkgs/development/python-modules/claripy/default.nix
deleted file mode 100644
index e48bc9bfa047..000000000000
--- a/pkgs/development/python-modules/claripy/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  cachetools,
-  decorator,
-  fetchFromGitHub,
-  pysmt,
-  pytestCheckHook,
-  setuptools,
-  typing-extensions,
-  z3-solver,
-}:
-
-buildPythonPackage rec {
-  pname = "claripy";
-  version = "9.2.193";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "angr";
-    repo = "claripy";
-    tag = "v${version}";
-    hash = "sha256-nZ7ORbhi0R79pcHpkx/lRVdfUsoutCqU+zHX8AICTUE=";
-  };
-
-  # z3 does not provide a dist-info, so python-runtime-deps-check will fail
-  pythonRemoveDeps = [ "z3-solver" ];
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    cachetools
-    decorator
-    pysmt
-    typing-extensions
-    z3-solver
-  ]
-  ++ z3-solver.requiredPythonModules;
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "claripy" ];
-
-  meta = {
-    description = "Python abstraction layer for constraint solvers";
-    homepage = "https://github.com/angr/claripy";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 35a0c931448c..669da03f7057 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -168,6 +168,7 @@ mapAliases {
   cheetah3 = ct3; # added 2026-07-24
   chromeprint = throw "'chromaprint' was removed as it depended on m2r which was removed."; # Added 2026-05-27
   cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
+  claripy = throw "'claripy' has been merged into 'angr'"; # Added 2026-09-27
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
   command_runner = throw "'command_runner' has been renamed to/replaced by 'command-runner'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ccb5a0f0958..aff6379ac0b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3186,8 +3186,6 @@ self: super: with self; {
 
   clarifai-protocol = callPackage ../development/python-modules/clarifai-protocol { };
 
-  claripy = callPackage ../development/python-modules/claripy { };
-
   class-doc = callPackage ../development/python-modules/class-doc { };
 
   classify-imports = callPackage ../development/python-modules/classify-imports { };
