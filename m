From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytask: 0.5.8 -> 0.6.0
Date: Mon, 18 May 2026 13:34:58 +0000
Message-ID: <521576.patch.1085cd5f2f54@nixpkgs.nixlore.dev>
In-Reply-To: <521576@nixpkgs.nixlore.dev>
References: <521576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521576/commits/1085cd5f2f5475567980ebd4c69f5135423a934e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/pytask-dev/pytask/releases/tag/v0.6.0
Diff: https://github.com/pytask-dev/pytask/compare/v0.5.8...v0.6.0
---
 .../python-modules/pytask/default.nix         | 41 +++++++++++--------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
index 543a1d5c2f9f..f1a72885331a 100644
--- a/pkgs/development/python-modules/pytask/default.nix
+++ b/pkgs/development/python-modules/pytask/default.nix
@@ -4,35 +4,35 @@
   fetchFromGitHub,
   hatchling,
   hatch-vcs,
-  attrs,
   click,
   click-default-group,
+  cloudpickle,
+  git,
+  msgspec,
+  nbmake,
   networkx,
   optree,
   packaging,
+  pexpect,
   pluggy,
+  pytest-xdist,
+  pytestCheckHook,
   rich,
   sqlalchemy,
-  universal-pathlib,
-  pytestCheckHook,
-  cloudpickle,
-  nbmake,
-  pexpect,
-  pytest-xdist,
   syrupy,
-  git,
+  universal-pathlib,
 }:
 
 buildPythonPackage rec {
   pname = "pytask";
-  version = "0.5.8";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytask-dev";
     repo = "pytask";
     tag = "v${version}";
-    hash = "sha256-tQUvqqbFUO3cw+dVPfCKiYyhwX31vqUBXr7GrRfPC+A=";
+    hash = "sha256-l7jQAUBb8iW5S8Am2cMCgqYcvtLq8UgEhrCNnSx9N1E=";
   };
 
   build-system = [
@@ -41,27 +41,34 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    attrs
     click
     click-default-group
-    networkx
+    msgspec
     optree
     packaging
     pluggy
     rich
     sqlalchemy
     universal-pathlib
-  ];
+  ]
+  ++ msgspec.optional-dependencies.toml;
+
+  optional-dependencies = {
+    dag = [ networkx ];
+  };
 
   nativeCheckInputs = [
-    pytestCheckHook
     cloudpickle
     git
     nbmake
     pexpect
     pytest-xdist
+    pytestCheckHook
     syrupy
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+
+  pytestFlags = [ "--snapshot-warn-unused" ];
 
   # The test suite runs the installed command for e2e tests
   preCheck = ''
@@ -73,13 +80,13 @@ buildPythonPackage rec {
     "test_download_file"
     # Racy
     "test_more_nested_pytree_and_python_node_as_return_with_names"
-    # Without uv, subprocess unexpectedly doesn't fail
-    "test_pytask_on_a_module_that_uses_the_functional_api"
     # Timeout
     "test_pdb_interaction_capturing_twice"
     "test_pdb_interaction_capturing_simple"
   ];
 
+  pythonImportsCheck = [ "pytask" ];
+
   meta = {
     description = "Workflow management system that facilitates reproducible data analyses";
     homepage = "https://github.com/pytask-dev/pytask";
