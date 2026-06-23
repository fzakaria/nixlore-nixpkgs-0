From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for zlib
Date: Tue, 23 Jun 2026 21:47:50 +0000
Message-ID: <490999.c4783764607@nixpkgs.nixlore.dev>
In-Reply-To: <490999@nixpkgs.nixlore.dev>
References: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999#issuecomment-4783764607
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to pass eval, i poked a build to see if this has *any* chance of working:
Patch collapsed in details because it is quite long
```diff
diff --git a/pkgs/by-name/gt/gtest/package.nix b/pkgs/by-name/gt/gtest/package.nix
index 49d5de368f04..6201fbff1876 100644
--- a/pkgs/by-name/gt/gtest/package.nix
+++ b/pkgs/by-name/gt/gtest/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
+  fetchurl,
+  cmakeMinimal,
   withAbseil ? false,
   abseil-cpp,
   re2,
@@ -36,11 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-HIHMxAUR4bjmFLoltJeIAVSulVQ6kVuIT2Ku+lwAx/4=";
+  src = fetchurl {
+    url = "https://github.com/google/googletest/archive/refs/tags/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-Zfq3AdmCnTjLd8FKzcQx0hCL/b+JeeQOuK5Wft8Qsnw=";
   };
 
   patches = [
@@ -48,8 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    cmake
-    ninja
+    cmakeMinimal
   ]
   ++ lib.optionals withAbseil [
     abseil-cpp
diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
index 6d813b919db7..a2b94333bcd2 100644
--- a/pkgs/by-name/zl/zlib-ng/package.nix
+++ b/pkgs/by-name/zl/zlib-ng/package.nix
@@ -1,22 +1,21 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  cmake,
+  fetchurl,
+  cmakeMinimal,
   pkg-config,
   gtest,
   withZlibCompat ? false,
+  withChecks ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zlib-ng";
   version = "2.3.3";
 
-  src = fetchFromGitHub {
-    owner = "zlib-ng";
-    repo = "zlib-ng";
-    rev = finalAttrs.version;
-    hash = "sha256-6GlHCnx9dQtmViPnvHnMS+l9Z+g6M8ynrSxLhLtmAKU=";
+  src = fetchurl {
+    url = "https://github.com/zlib-ng/zlib-ng/archive/refs/tags/${finalAttrs.version}.tar.gz";
+    hash = "sha256-+cZaqchS64JVtjb9nwfOHEBvBh7Bmi59UIsxjKDJB9E=";
   };
 
   outputs = [
@@ -26,8 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  doCheck = withChecks;
+
   nativeBuildInputs = [
-    cmake
+    cmakeMinimal
     pkg-config
   ];
 
@@ -37,12 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-D_XOPEN_SOURCE=700";
   };
 
-  buildInputs = [ gtest ];
+  checkInputs = [ gtest ];
 
   cmakeFlags = [
     "-DCMAKE_INSTALL_PREFIX=/"
     "-DBUILD_SHARED_LIBS=ON"
     "-DINSTALL_UTILS=OFF"
+    (lib.cmakeBool "WITH_GTEST" withChecks)
   ]
   ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..ec3da5bca618 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -573,7 +573,7 @@ with pkgs;
         curl = buildPackages.curlMinimal.override (old: rec {
           # break dependency cycles
           fetchurl = stdenv.fetchurlBoot;
-          zlib = buildPackages.zlib.override { fetchurl = stdenv.fetchurlBoot; };
+          zlib = buildPackages.zlib.override { fetchurl = stdenv.fetchurlBoot; withChecks = false; };
           pkg-config = buildPackages.pkg-config.override (old: {
             pkg-config = old.pkg-config.override {
               fetchurl = stdenv.fetchurlBoot;
@@ -6958,12 +6958,7 @@ with pkgs;
 
   xgboostWithCuda = xgboost.override { cudaSupport = true; };
 
-  zlib = callPackage ../development/libraries/zlib {
-    stdenv =
-      # zlib is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
-      # that does not propagate xcrun.
-      if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-  };
+  zlib = zlib-ng.override { withZlibCompat = true; };
 
   inherit
     (rec {

```
