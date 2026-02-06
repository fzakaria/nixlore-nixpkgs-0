From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3.pkgs.numba: categorise expression arguments
Date: Fri, 06 Feb 2026 16:13:24 +0000
Message-ID: <487673.patch.06195a0c24d5@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/06195a0c24d5ea98d3ff1535340a3984c10f2ba3
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 1511aad23cab..57adb9fd39b0 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -2,19 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python,
   buildPythonPackage,
+  replaceVars,
+
+  # nativeBuildInputs
   setuptools,
-  numpy,
-  numpy_1,
+
+  # dependencies
   llvmlite,
-  replaceVars,
-  writers,
+  numpy,
+
+  # tests
   numba,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
-
-  config,
+  numpy_1,
+  writers,
+  python,
 
   # CUDA-only dependencies:
   addDriverRunpath,
@@ -22,6 +26,7 @@
   cudaPackages,
 
   # CUDA flags:
+  config,
   cudaSupport ? config.cudaSupport,
   testsWithoutSandbox ? false,
   doFullCheck ? false,
