From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanodbc: 2.14.0 -> 3.0.8
Date: Sun, 08 Nov 2026 21:20:25 +0000
Message-ID: <585120.patch.6b4662f90ee0@nixpkgs.nixlore.dev>
In-Reply-To: <585120@nixpkgs.nixlore.dev>
References: <585120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585120/commits/6b4662f90ee0f1f7ae3a500a5bf015af41caf39f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/na/nanodbc/package.nix | 42 +++++++++++++----------------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/na/nanodbc/package.nix b/pkgs/by-name/na/nanodbc/package.nix
index 13539fc07e08..64b9ddaeffa2 100644
--- a/pkgs/by-name/na/nanodbc/package.nix
+++ b/pkgs/by-name/na/nanodbc/package.nix
@@ -2,47 +2,41 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
-  catch2,
   cmake,
+  ctestCheckHook,
   unixodbc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanodbc";
-  version = "2.14.0";
+  version = "3.0.8";
 
   src = fetchFromGitHub {
     owner = "nanodbc";
     repo = "nanodbc";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-dVUOwA7LfLqcQq2nc6OAha0krmgTy5RUHupBVrNdo4g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GUC7JlI5Bp5javoTaWXsMdE3B0N9xiaHz/PlIrFkMXM=";
   };
 
-  patches = [
-    # Include cstdint with Clang instead of relying on transitive includes.
-    (fetchpatch {
-      url = "https://github.com/nanodbc/nanodbc/commit/64282577ec0005094c6df186bc424f1d2fab19a0.patch";
-      hash = "sha256-KQE1u+yUAPgVqov2xDJf6nh+A8egMqqPcDdnw6WpPpY=";
-    })
-  ];
-
-  postPatch = ''
-    cp ${catch2}/include/catch2/catch.hpp test/catch/catch.hpp
-
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ unixodbc ];
 
+  nativeCheckInputs = [ ctestCheckHook ];
+  doCheck = true;
+  ctestFlags = [
+    "-R"
+    "^utility_tests$"
+  ];
+
   cmakeFlags =
-    if (stdenv.hostPlatform.isStatic) then
-      [ "-DBUILD_STATIC_LIBS=ON" ]
-    else
-      [ "-DBUILD_SHARED_LIBS=ON" ];
+    lib.optionals stdenv.cc.isClang [ (lib.cmakeBool "NANODBC_FORCE_LIBCXX" false) ]
+    ++ (
+      if (stdenv.hostPlatform.isStatic) then
+        [ "-DBUILD_STATIC_LIBS=ON" ]
+      else
+        [ "-DBUILD_SHARED_LIBS=ON" ]
+    );
 
   meta = {
     homepage = "https://github.com/nanodbc/nanodbc";
