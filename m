From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-notebook: don't depend on coverage
Date: Fri, 21 Nov 2025 02:17:31 +0000
Message-ID: <463611.patch.f07ec348d319@nixpkgs.nixlore.dev>
In-Reply-To: <463611@nixpkgs.nixlore.dev>
References: <463611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463611/commits/f07ec348d319ef5f701d8ea50dc5eec2b44181dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-notebook/default.nix            | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
index 597c27f2b049..6d24c8c2ac60 100644
--- a/pkgs/development/python-modules/pytest-notebook/default.nix
+++ b/pkgs/development/python-modules/pytest-notebook/default.nix
@@ -18,7 +18,6 @@
 
   # tests
   black,
-  coverage,
   ipykernel,
   pytest-cov-stub,
   pytest-regressions,
@@ -39,6 +38,12 @@ buildPythonPackage rec {
     hash = "sha256-LoK0wb7rAbVbgyURCbSfckWvJDef3tPY+7V4YU1IBRU=";
   };
 
+  postPatch = ''
+    # we disable the tests relying on coverage for unrelated reasons
+    substituteInPlace tests/test_execution.py \
+      --replace-fail "from coverage import CoverageData" ""
+  '';
+
   build-system = [
     flit-core
   ];
@@ -62,7 +67,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     black
-    coverage
     ipykernel
     pytest-cov-stub
     pytest-regressions
