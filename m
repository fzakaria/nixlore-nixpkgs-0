From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] microsoft-gsl: 4.0.0 -> 4.2.0
Date: Wed, 17 Sep 2025 17:54:53 +0000
Message-ID: <443820.patch.f8e3fc18b602@nixpkgs.nixlore.dev>
In-Reply-To: <443820@nixpkgs.nixlore.dev>
References: <443820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443820/commits/f8e3fc18b60256244bec637822fd7e964b96d4f9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build with CMake 4.

Diff: https://github.com/Microsoft/GSL/compare/v4.0.0...v4.2.0

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/mi/microsoft-gsl/package.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix
index 1ababa6047a5..232517d6663f 100644
--- a/pkgs/by-name/mi/microsoft-gsl/package.nix
+++ b/pkgs/by-name/mi/microsoft-gsl/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   gtest,
   pkg-config,
@@ -10,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "microsoft-gsl";
-  version = "4.0.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "GSL";
     rev = "v${version}";
-    hash = "sha256-cXDFqt2KgMFGfdh6NGE+JmP4R0Wm9LNHM0eIblYe6zU=";
+    hash = "sha256-NrnYfCCeQ50oHYFbn9vh5Z4mfyxc0kAM3qnzQdq9gyM=";
   };
 
   nativeBuildInputs = [
@@ -25,17 +24,8 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [ gtest ];
 
-  # negate the `-Werror` flag as Microsoft doesn't build with clang
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error";
-
-  patches = [
-    # nvcc doesn't recognize the "gsl" attribute namespace (microsoft/onnxruntime#13573)
-    # only affects nvcc
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/microsoft/onnxruntime/4bfa69def85476b33ccfaf68cf070f3fb65d39f7/cmake/patches/gsl/1064.patch";
-      hash = "sha256-0jESA+VENWQms9HGE0jRiZZuWLJehBlbArxSaQbYOrM=";
-    })
-  ];
+  # C++17 required by latest gtest
+  env.NIX_CFLAGS_COMPILE = "-std=c++17";
 
   doCheck = true;
 
