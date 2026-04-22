From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pint: don't depend on pytest-benchmark
Date: Wed, 22 Apr 2026 22:08:14 +0000
Message-ID: <512558.patch.c42235a78151@nixpkgs.nixlore.dev>
In-Reply-To: <512558@nixpkgs.nixlore.dev>
References: <512558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512558/commits/c42235a7815138eb74ab129a9dadb69820374686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
index c02656ed592b..a2c95b8796fe 100644
--- a/pkgs/development/python-modules/pint/default.nix
+++ b/pkgs/development/python-modules/pint/default.nix
@@ -15,7 +15,6 @@
 
   # tests
   pytestCheckHook,
-  pytest-benchmark,
   numpy,
   matplotlib,
   uncertainties,
@@ -54,12 +53,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-benchmark
     matplotlib
     writableTmpDirAsHomeHook
   ];
 
-  pytestFlags = [ "--benchmark-disable" ];
+  disabledTestPaths = [
+    "pint/testsuite/benchmarks"
+  ];
 
   meta = {
     changelog = "https://github.com/hgrecco/pint/blob/${version}/CHANGES";
