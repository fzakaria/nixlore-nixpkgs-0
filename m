From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.angr: add passthru.tests
Date: Thu, 05 Feb 2026 16:45:12 +0000
Message-ID: <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341/commits/5ee8361fb645ef7c8b0083cd4a3bcfc15706fb55
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/angr/default.nix           | 35 +++++++++++++++++--
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index dccc833efd15..1bd53c40a1c7 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   archinfo,
+  angr,
   buildPythonPackage,
   cachetools,
   capstone,
@@ -116,9 +117,6 @@ buildPythonPackage rec {
     "linux"
   ];
 
-  # cle is executing the tests with the angr binaries
-  doCheck = false;
-
   pythonImportsCheck = [
     "angr"
     "claripy"
@@ -128,6 +126,37 @@ buildPythonPackage rec {
     "pypcode"
   ];
 
+  doCheck = false; # tests require optional dependencies (also several tests are OOM killed)
+  passthru.tests.pytest = angr.overridePythonAttrs (prev: {
+    doCheck = true;
+    dependencies =
+      prev.dependencies
+      ++ prev.optional-dependencies.angrdb
+      ++ prev.optional-dependencies.unicorn
+      ++ prev.optional-dependencies.keystone;
+  });
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-insta
+  ];
+
+  preCheck =
+    let
+      binaries = fetchFromGitHub {
+        owner = "angr";
+        repo = "binaries";
+        tag = "v${version}";
+        hash = "sha256-x5Ot4UlJelvYANQc8h0O6FlMEEKtdWDrrQ1ku1cwey4=";
+      };
+    in
+    ''
+      cd ..
+      cp -r ${binaries} binaries
+    '';
+
+  enabledTestPaths = [ "source/tests" ];
+
   meta = {
     description = "Powerful and user-friendly binary analysis platform";
     homepage = "https://angr.io/";
