From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python311Packages.simple-parsing: fix darwin test deps
Date: Tue, 20 Jan 2026 10:46:59 +0000
Message-ID: <481916.patch.f2784b7205f4@nixpkgs.nixlore.dev>
In-Reply-To: <481916@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916/commits/f2784b7205f4f592acb1df498286e4a73a11a506
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simple-parsing/default.nix | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
index c82f5434b786..b04b2e51b571 100644
--- a/pkgs/development/python-modules/simple-parsing/default.nix
+++ b/pkgs/development/python-modules/simple-parsing/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -57,17 +58,22 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "simple_parsing" ];
 
-  nativeCheckInputs = [
-    matplotlib
-    numpy
-    orion
-    pytest-benchmark
-    pytest-regressions
-    pytestCheckHook
-  ];
+  nativeCheckInputs =
+    [
+      matplotlib
+      numpy
+      pytest-benchmark
+      pytest-regressions
+      pytestCheckHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ orion ];
 
   pytestFlags = [ "--benchmark-disable" ];
 
+  preCheck = ''
+    export MPLBACKEND=Agg
+  '';
+
   disabledTests = [
     # AssertionError
     # https://github.com/lebrice/SimpleParsing/issues/338
