From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pydantic: 2.13.4 -> 2.14.4
Date: Mon, 23 Nov 2026 02:46:28 +0000
Message-ID: <591947.patch.e7a3b5c53505@nixpkgs.nixlore.dev>
In-Reply-To: <591947@nixpkgs.nixlore.dev>
References: <591947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591947/commits/e7a3b5c5350564883b09b03dee8a8b6080ca49b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic/compare/v2.13.4...v2.14.4

Changelog: https://github.com/pydantic/pydantic/blob/v2.14.4/HISTORY.md
(cherry picked from commit 6c10a2529bee9ab9702623d5f1d02cc213dead50)
---
 .../python-modules/pydantic/default.nix           | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index 08df80d3936b..a7918673b10d 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   hatchling,
@@ -29,25 +28,16 @@
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "2.13.4";
+  version = "2.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
     tag = "v${version}";
-    hash = "sha256-G4Xo6BF6tOn4g/qG3RNDP3/+lYnCOuw3AB1OrVOGcSA=";
+    hash = "sha256-RZ70cbRbA+fNAgzZdEQbklTICmvvtz0oD53ZqUCQPzg=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pytest-9.1-compat.patch";
-      url = "https://github.com/pydantic/pydantic/commit/f257d0155c6643fbda9516af6b2c4ca082ed7651.patch";
-      excludes = [ "uv.lock" ];
-      hash = "sha256-azclSDYY/H8RcerNvI07njwLzr8fyIZ17nM18y/edVo=";
-    })
-  ];
-
   postPatch = ''
     sed -i "/--benchmark/d" pyproject.toml
   '';
@@ -86,6 +76,7 @@ buildPythonPackage rec {
     "tests/pydantic_core/benchmarks"
 
     # avoid cyclic dependency
+    "tests/pydantic_core/test_docstrings.py"
     "tests/test_docs.py"
   ];
 
