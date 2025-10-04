From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-fortran: unstable-2022-03-02 -> 0-unstable-2025-10-03
Date: Sat, 04 Oct 2025 16:33:58 +0000
Message-ID: <448572.patch.006b02abd45a@nixpkgs.nixlore.dev>
In-Reply-To: <448572@nixpkgs.nixlore.dev>
References: <448572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448572/commits/006b02abd45a2cab7ab6c7a26c64ec56eb260f77
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-fortran/default.nix       | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-fortran/default.nix b/pkgs/development/python-modules/sphinx-fortran/default.nix
index 341b3a5ce5e0..d154c7e15675 100644
--- a/pkgs/development/python-modules/sphinx-fortran/default.nix
+++ b/pkgs/development/python-modules/sphinx-fortran/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  future,
+  pythonOlder,
   numpy,
   sphinx,
   six,
@@ -11,18 +11,18 @@
 
 buildPythonPackage {
   pname = "sphinx-fortran";
-  version = "unstable-2022-03-02";
+  version = "unstable-2025-10-03";
   format = "setuptools";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "VACUMM";
     repo = "sphinx-fortran";
-    rev = "394ae990b43ed43fcff8beb048632f5e99794264";
-    hash = "sha256-IVKu5u9gqs7/9EZrf4ZYd12K6J31u+/B8kk4+8yfohM=";
+    rev = "b14f438c1cc74d1dbcd5acd9a330c3b509caab56";
+    hash = "sha256-baWzxtu285z9BIH5HzMTASo2nZpOk3Q0rKcdkoul588=";
   };
 
   propagatedBuildInputs = [
-    future
     numpy
     sphinx
     six
@@ -30,9 +30,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "sphinxfortran" ];
 
-  # Tests are failing because reference files are not updated
-  doCheck = false;
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
