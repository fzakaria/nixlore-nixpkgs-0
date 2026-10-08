From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: 2.75.0 -> 2.77.0
Date: Thu, 08 Oct 2026 12:00:25 +0000
Message-ID: <571696.patch.639b6d281319@nixpkgs.nixlore.dev>
In-Reply-To: <571696@nixpkgs.nixlore.dev>
References: <571696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571696/commits/639b6d2813194b0c718807559d15d16ac2c3fb5c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/beam/compare/v2.75.0...v2.77.0

Changelog: https://github.com/apache/beam/blob/v2.77.0/CHANGES.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/apache-beam/default.nix         | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 0e54fbd2758f..6ad5f4f07e41 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -66,7 +66,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apache-beam";
-  version = "2.75.0";
+  version = "2.77.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -74,7 +74,7 @@ buildPythonPackage (finalAttrs: {
     owner = "apache";
     repo = "beam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jlY46uVYECZGrT4hCd2eo6QoM4zUm+veGcgcPsHdD5A=";
+    hash = "sha256-JaIMkMLXfkst8HZs4fFUgRBDZ2YzyyfZd/wrgDkjp3A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sdks/python";
@@ -89,8 +89,8 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "distlib==0.4.2" "distlib" \
-      --replace-fail "cython>=3.2.5,<4" "cython" \
+      --replace-fail "distlib==0.4.3" "distlib" \
+      --replace-fail "cython>=3.2.6,<4" "cython" \
       --replace-fail "numpy>=1.14.3,<2.5.0" "numpy" \
       --replace-fail "==" ">="
 
@@ -100,14 +100,9 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
-    "cryptography"
-    "envoy-data-plane"
-    "httplib2"
-    "jsonpickle"
     "numpy"
     "objsize"
     "protobuf"
-    "pyarrow"
   ];
 
   build-system = [
@@ -235,6 +230,7 @@ buildPythonPackage (finalAttrs: {
 
     # FIXME AttributeError: 'Namespace' object has no attribute 'test_pipeline_options'
     # Upstream issue https://github.com/apache/beam/issues/33853
+    "apache_beam/runners/portability/kafka_streams_runner_test.py"
     "apache_beam/runners/portability/prism_runner_test.py"
 
     # FIXME ValueError: Unable to run pipeline with requirement: unsupported_requirement
