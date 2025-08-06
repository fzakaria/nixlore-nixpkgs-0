From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybind11: catch -> catch2
Date: Wed, 06 Aug 2025 19:36:43 +0000
Message-ID: <431555.patch.b67cb73f0373@nixpkgs.nixlore.dev>
In-Reply-To: <431555@nixpkgs.nixlore.dev>
References: <431555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431555/commits/b67cb73f03732d194b953097b5a3f2027f564f11
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream use catch2. When we provide catch,
https://hydra.nixos.org/build/302959038/nixlog/1 says:
```
-- Catch not detected. Interpreter tests will be skipped.
Install Catch headers manually or use `cmake -DDOWNLOAD_CATCH=ON` to fetch them automatically.
```

With this, we correctly get:
```
-- Building interpreter tests using Catch v2.13.10
```
---
 pkgs/development/python-modules/pybind11/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index e4ba0f17a025..993c27748168 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -10,7 +10,7 @@
   boost,
   eigen,
   python,
-  catch,
+  catch2,
   numpy,
   pytestCheckHook,
   libxcrypt,
@@ -59,6 +59,7 @@ buildPythonPackage rec {
 
   cmakeFlags = [
     "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
+    "-DCATCH_INCLUDE_DIR=${lib.getDev catch2}/include/catch2"
     "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
   ]
   ++ lib.optionals (python.isPy3k && !stdenv.cc.isClang) [ "-DPYBIND11_CXX_STANDARD=-std=c++17" ];
@@ -76,7 +77,7 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
-    catch
+    catch2
     numpy
     pytestCheckHook
   ];
