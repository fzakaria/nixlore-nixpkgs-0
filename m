From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fatrop: 0.0.4 -> 1.0.0
Date: Mon, 16 Feb 2026 17:29:26 +0000
Message-ID: <491103.patch.55d00aa8e050@nixpkgs.nixlore.dev>
In-Reply-To: <491103@nixpkgs.nixlore.dev>
References: <491103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491103/commits/55d00aa8e050c4d26b2d9e98b6811ded88366a47
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatrop/package.nix | 24 +++++++++++-------------
 pkgs/top-level/python-packages.nix |  7 -------
 2 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index 12bdf9dfd719..58f3b6bb9244 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -1,42 +1,40 @@
 {
-  blasfeo,
-  cmake,
-  fetchFromGitHub,
   lib,
-  llvmPackages,
-  python3Packages,
-  pythonSupport ? false,
   stdenv,
+
+  fetchFromGitHub,
+
+  cmake,
+  blasfeo,
+  llvmPackages,
+  gtest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fatrop";
-  version = "0.0.4";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "meco-group";
     repo = "fatrop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XVOS9L2vQeFkPXZieX1ZJiVagR0f2BtiRmSDPB9LQeI=";
+    hash = "sha256-iPYNbDN/rqx33y4zPD49WpGG3CP78cPwRlWnfVRktKc=";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     blasfeo
   ]
-  ++ lib.optionals pythonSupport [ python3Packages.pybind11 ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_DOCS" true)
-    (lib.cmakeBool "ENABLE_MULTITHREADING" true)
     (lib.cmakeBool "BUILD_WITH_BLASFEO" false)
-    (lib.cmakeBool "WITH_PYTHON" pythonSupport)
-    (lib.cmakeBool "WITH_SPECTOOL" false) # this depends on casadi
   ];
 
   doCheck = true;
 
+  checkInputs = [ gtest ];
+
   meta = {
     description = "Nonlinear optimal control problem solver that aims to be fast, support a broad class of optimal control problems and achieve a high numerical robustness";
     homepage = "https://github.com/meco-group/fatrop";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a84b34e2e7a..aaf2fbe92dfd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5359,13 +5359,6 @@ self: super: with self; {
 
   fastuuid = callPackage ../development/python-modules/fastuuid { };
 
-  fatrop = toPythonModule (
-    pkgs.fatrop.override {
-      pythonSupport = true;
-      python3Packages = self;
-    }
-  );
-
   faust-cchardet = callPackage ../development/python-modules/faust-cchardet { };
 
   fava = callPackage ../development/python-modules/fava { };
