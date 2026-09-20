From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firestarter: add versionCheckHook, modernize
Date: Sun, 20 Sep 2026 19:11:32 +0000
Message-ID: <565313.patch.7aa6bdcf4ed7@nixpkgs.nixlore.dev>
In-Reply-To: <565313@nixpkgs.nixlore.dev>
References: <565313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565313/commits/7aa6bdcf4ed78eb00f45e9fd5c2d139729d618b8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fi/firestarter/package.nix | 52 +++++++++++++++++--------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fi/firestarter/package.nix b/pkgs/by-name/fi/firestarter/package.nix
index 660b3239c365..4e74e4395095 100644
--- a/pkgs/by-name/fi/firestarter/package.nix
+++ b/pkgs/by-name/fi/firestarter/package.nix
@@ -9,19 +9,24 @@
   glibc,
   git,
   pkg-config,
+  installShellFiles,
   config,
   cudaPackages,
+  versionCheckHook,
   withCuda ? config.cudaSupport,
 }:
 
 let
-  hwloc = stdenv.mkDerivation rec {
+  hwloc = stdenv.mkDerivation (finalAttrs: {
     pname = "hwloc";
     version = "2.2.0";
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     src = fetchzip {
-      url = "https://download.open-mpi.org/release/hwloc/v${lib.versions.majorMinor version}/hwloc-${version}.tar.gz";
-      sha256 = "1ibw14h9ppg8z3mmkwys8vp699n85kymdz20smjd2iq9b67y80b6";
+      url = "https://download.open-mpi.org/release/hwloc/v${lib.versions.majorMinor finalAttrs.version}/hwloc-${finalAttrs.version}.tar.gz";
+      hash = "sha256-ZgHkj1kJR9Fk1UD8Vv0syKZk7kba81nr+OjdmyAJfMU=";
     };
 
     configureFlags = [
@@ -53,10 +58,10 @@ let
       "doc"
       "man"
     ];
-  };
+  });
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "firestarter";
   version = "2.0";
 
@@ -66,22 +71,33 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "tud-zih-energy";
     repo = "FIRESTARTER";
-    tag = "v${version}";
-    hash = "sha256-Q1jIvcuiAUzyF0v32beIqZLyMPeZUjoikY3awmmQZsY=";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
+    hash = "sha256-Q1jIvcuiAUzyF0v32beIqZLyMPeZUjoikY3awmmQZsY=";
   };
 
   postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'set(_FIRESTARTER_VERSION_STRING "unknown")' \
+        'set(_FIRESTARTER_VERSION_STRING "v${finalAttrs.version}")'
+
     substituteInPlace lib/nitro/CMakeLists.txt \
-      --replace-fail 'cmake_minimum_required(VERSION 3.2)' 'cmake_minimum_required(VERSION 3.10)'
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.2)' \
+        'cmake_minimum_required(VERSION 3.10)'
+
     substituteInPlace lib/json/CMakeLists.txt \
-      --replace-fail 'cmake_minimum_required(VERSION 3.1)' 'cmake_minimum_required(VERSION 3.10)'
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.1)' \
+        'cmake_minimum_required(VERSION 3.10)'
   '';
 
   nativeBuildInputs = [
     cmake
     git
     pkg-config
+    installShellFiles
   ]
   ++ lib.optionals withCuda [
     addDriverRunpath
@@ -109,21 +125,23 @@ stdenv.mkDerivation rec {
   };
 
   cmakeFlags = [
-    "-DFIRESTARTER_BUILD_HWLOC=OFF"
-    "-DCMAKE_C_COMPILER_WORKS=1"
-    "-DCMAKE_CXX_COMPILER_WORKS=1"
+    (lib.cmakeBool "FIRESTARTER_BUILD_HWLOC" false)
+    (lib.cmakeFeature "CMAKE_C_COMPILER_WORKS" "1")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER_WORKS" "1")
   ]
   ++ lib.optionals withCuda [
-    "-DFIRESTARTER_BUILD_TYPE=FIRESTARTER_CUDA"
+    (lib.cmakeFeature "FIRESTARTER_BUILD_TYPE" "FIRESTARTER_CUDA")
   ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    cp src/FIRESTARTER${lib.optionalString withCuda "_CUDA"} $out/bin/
+    installBin src/FIRESTARTER${lib.optionalString withCuda "_CUDA"}
     runHook postInstall
   '';
 
+  doInstallCheck = !withCuda; # tries to access GPU
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   postFixup = lib.optionalString withCuda ''
     addDriverRunpath $out/bin/FIRESTARTER_CUDA
   '';
@@ -138,6 +156,6 @@ stdenv.mkDerivation rec {
       marenz
     ];
     license = lib.licenses.gpl3;
-    mainProgram = "FIRESTARTER";
+    mainProgram = "FIRESTARTER${lib.optionalString withCuda "_CUDA"}";
   };
-}
+})
