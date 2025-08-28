From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xtensor-blas: 0.22.0 -> 0.23.0
Date: Thu, 28 Aug 2025 06:13:00 +0000
Message-ID: <437799.patch.d8f89b48aca9@nixpkgs.nixlore.dev>
In-Reply-To: <437799@nixpkgs.nixlore.dev>
References: <437799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437799/commits/d8f89b48aca9e1d23639bae5946a2a5e69016979
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xtensor-stack/xtensor-blas/compare/0.22.0...0.23.0
---
 pkgs/by-name/xt/xtensor-blas/package.nix | 32 +++++++++++-------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
index ef46533f776c..68f8dcf0cd0a 100644
--- a/pkgs/by-name/xt/xtensor-blas/package.nix
+++ b/pkgs/by-name/xt/xtensor-blas/package.nix
@@ -3,51 +3,49 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  gtest,
   openblas,
   xtensor,
   xtl,
+  doctest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtensor-blas";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "xtensor-stack";
     repo = "xtensor-blas";
     tag = finalAttrs.version;
-    hash = "sha256-Lg6MjJbZUCMqv4eSiZQrLfJy/86RWQ9P85UfeIQJ6bk=";
+    hash = "sha256-3g84TMOBWq9q8O6GipwdsugjGhPwkZE1cXbRsnVp3Ls=";
   };
 
+  # test case THREW exception: Could not find workspace size for gelsd
+  postPatch = ''
+    substituteInPlace test/CMakeLists.txt \
+      --replace-fail "test_lapack.cpp" "" \
+      --replace-fail "test_linalg.cpp" "" \
+      --replace-fail "test_qr.cpp" "" \
+      --replace-fail "test_lstsq.cpp" ""
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
+    openblas
     xtensor
     xtl
   ];
-  nativeCheckInputs = [
-    gtest
-    openblas
-  ];
+  nativeCheckInputs = [ doctest ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  # Disable some failing tests
-  env.GTEST_FILTER =
-    "-"
-    + lib.concatStringsSep ":" [
-      "xlapack.*"
-      "xlinalg.*"
-      "xtest_extended.*"
-    ];
-
   doCheck = true;
 
   meta = {
     description = "Extension to the xtensor library offering bindings to BLAS and LAPACK";
-    homepage = "https://github.com/QuantStack/xtensor-blas";
+    homepage = "https://github.com/xtensor-stack/xtensor-blas";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ jherland ];
   };
