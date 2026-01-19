From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: 2.69.0 -> 2.70.0
Date: Mon, 19 Jan 2026 18:13:57 +0000
Message-ID: <481721.patch.4dd6b692ef9e@nixpkgs.nixlore.dev>
In-Reply-To: <481721@nixpkgs.nixlore.dev>
References: <481721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481721/commits/4dd6b692ef9e58a218bccb8584d7a4ba6dc0d020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/beam/compare/v2.69.0...v2.70.0

Changelog: https://github.com/apache/beam/blob/v2.70.0/CHANGES.md
---
 pkgs/development/python-modules/apache-beam/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index ff12480ceb25..74c693370cc5 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -59,19 +59,20 @@
   sqlalchemy,
   tenacity,
   testcontainers,
+  which,
   pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "apache-beam";
-  version = "2.69.0";
+  version = "2.70.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "beam";
     tag = "v${version}";
-    hash = "sha256-7trrdGQ9jkzG+5/PyBMvHXjR0B4HjOxBhUuxXEcKkLg=";
+    hash = "sha256-sySHoknK2FmiAEOpRdF9i3vA6NvnDrZyBCghVoyEzLw=";
   };
 
   sourceRoot = "${src.name}/sdks/python";
@@ -170,6 +171,7 @@ buildPythonPackage rec {
     sqlalchemy
     tenacity
     testcontainers
+    which
   ];
 
   # Make sure we're running the tests for the actually installed
@@ -197,6 +199,9 @@ buildPythonPackage rec {
     #
     "apache_beam/io/external/xlang_jdbcio_it_test.py"
 
+    # AttributeError: '_TruncatingFileHandle' object has no attribute 'close'.
+    "apache_beam/ml/rag/ingestion/milvus_search_it_test.py"
+
     # These tests depend on the availability of specific servers backends.
     "apache_beam/runners/portability/flink_runner_test.py"
     "apache_beam/runners/portability/samza_runner_test.py"
