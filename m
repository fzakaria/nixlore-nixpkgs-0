From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 16:10:27 +0000
Message-ID: <560590.patch.cc677c6fab25@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590/commits/cc677c6fab25e386bb8333d91435302efbbc1975
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/jbeder/yaml-cpp/releases/tag/yaml-cpp-0.9.0
diff: https://github.com/jbeder/yaml-cpp/compare/0.8.0...yaml-cpp-0.9.0
---
 pkgs/by-name/ya/yaml-cpp/package.nix | 28 ++++++----------------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
index 284372846afb..bc9fbeac2c6b 100644
--- a/pkgs/by-name/ya/yaml-cpp/package.nix
+++ b/pkgs/by-name/ya/yaml-cpp/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   gitUpdater,
   cmake,
   static ? stdenv.hostPlatform.isStatic,
@@ -10,30 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yaml-cpp";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "jbeder";
     repo = "yaml-cpp";
-    rev = finalAttrs.version;
-    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
+    tag = "yaml-cpp-${finalAttrs.version}";
+    hash = "sha256-+FOsPQY44h1g9tEw3O281LkiYKXdW2jnFKw+oTRkhGw=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "yaml-cpp-fix-cmake-4.patch";
-      url = "https://github.com/jbeder/yaml-cpp/commit/c2680200486572baf8221ba052ef50b58ecd816e.patch";
-      hash = "sha256-1kXRa+xrAbLEhcJxNV1oGHPmayj1RNIe6dDWXZA3mUA=";
-    })
-    # Fix build with gcc15
-    # https://github.com/jbeder/yaml-cpp/pull/1310
-    (fetchpatch {
-      name = "yaml-cpp-add-include-cstdint-gcc15.patch";
-      url = "https://github.com/jbeder/yaml-cpp/commit/7b469b4220f96fb3d036cf68cd7bd30bd39e61d2.patch";
-      hash = "sha256-4Mua6cYD8UR+fJfFeu0fdYVFprsiuF89HvbaTByz9nI=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -41,14 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DYAML_CPP_BUILD_TOOLS=false"
+    (lib.cmakeBool "YAML_CPP_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "YAML_CPP_BUILD_TOOLS" false)
     (lib.cmakeBool "YAML_BUILD_SHARED_LIBS" (!static))
-    "-DINSTALL_GTEST=false"
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater { rev-prefix = "yaml-cpp-"; };
 
   meta = {
     description = "YAML parser and emitter for C++";
