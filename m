From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.incremental: 24.7.2 -> 24.11.0
Date: Fri, 28 Nov 2025 06:48:28 +0000
Message-ID: <465857.patch.e10e2fc22d43@nixpkgs.nixlore.dev>
In-Reply-To: <465857@nixpkgs.nixlore.dev>
References: <465857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465857/commits/e10e2fc22d431ae80d031d457ec0aa2c37201d20
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/twisted/incremental/compare/incremental-24.7.2...incremental-24.11.0

Changelog: https://github.com/twisted/incremental/blob/incremental-24.11.0/NEWS.rst
---
 .../python-modules/incremental/default.nix    | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/incremental/default.nix b/pkgs/development/python-modules/incremental/default.nix
index dd15dca3079d..eb28003c170a 100644
--- a/pkgs/development/python-modules/incremental/default.nix
+++ b/pkgs/development/python-modules/incremental/default.nix
@@ -1,10 +1,10 @@
 {
   buildPythonPackage,
-  click,
   fetchFromGitHub,
+  hatchling,
   lib,
+  packaging,
   pythonOlder,
-  setuptools,
   tomli,
   twisted,
 }:
@@ -12,25 +12,19 @@
 let
   incremental = buildPythonPackage rec {
     pname = "incremental";
-    version = "24.7.2";
+    version = "24.11.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "twisted";
       repo = "incremental";
       tag = "incremental-${version}";
-      hash = "sha256-5MlIKUaBUwLTet23Rjd2Opf5e54LcHuZDowcGon0lOE=";
+      hash = "sha256-GkTCQYGrgCUzizSgKhWeqJ25pfaYA7eUJIHt0q/iO0E=";
     };
 
-    # From upstream's pyproject.toml:
-    # "Keep this aligned with the project dependencies."
-    build-system = dependencies;
+    build-system = [ hatchling ];
 
-    dependencies = [ setuptools ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
-
-    optional-dependencies = {
-      scripts = [ click ];
-    };
+    dependencies = [ packaging ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
     # escape infinite recursion with twisted
     doCheck = false;
@@ -50,10 +44,11 @@ let
     pythonImportsCheck = [ "incremental" ];
 
     meta = {
-      changelog = "https://github.com/twisted/incremental/blob/${src.rev}/NEWS.rst";
+      changelog = "https://github.com/twisted/incremental/blob/${src.tag}/NEWS.rst";
       homepage = "https://github.com/twisted/incremental";
       description = "Small library that versions your Python projects";
       license = lib.licenses.mit;
+      mainProgram = "incremental";
       maintainers = with lib.maintainers; [ dotlambda ];
     };
   };
