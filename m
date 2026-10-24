From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.line-profiler: update build-system
Date: Sat, 24 Oct 2026 08:10:31 +0000
Message-ID: <578202.patch.9904f23555e9@nixpkgs.nixlore.dev>
In-Reply-To: <578202@nixpkgs.nixlore.dev>
References: <578202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578202/commits/9904f23555e9140b7b4d8af66de48f64ddd56f8a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/line-profiler/default.nix     | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
index 440f9ed98e1c..07124b2e20d4 100644
--- a/pkgs/development/python-modules/line-profiler/default.nix
+++ b/pkgs/development/python-modules/line-profiler/default.nix
@@ -1,20 +1,22 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  cmake,
   cython,
-  isPyPy,
+  fetchFromGitHub,
   ipython,
-  scikit-build,
-  cmake,
+  isPyPy,
   pytestCheckHook,
+  scikit-build,
+  setuptools,
+  typing-extensions,
   ubelt,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "line-profiler";
   version = "5.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = isPyPy;
 
@@ -25,12 +27,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-GWByg1TxFWmLm6hDjaMk2kJE6VgX1kxoVT4OH3XA0GI=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     cython
     cmake
     scikit-build
   ];
 
+  dependencies = [ typing-extensions ];
+
   nativeCheckInputs = [
     pytestCheckHook
     ubelt
