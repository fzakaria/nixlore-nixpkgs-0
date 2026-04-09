From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bio-gappa: fix build with gcc15
Date: Thu, 09 Apr 2026 09:48:20 +0000
Message-ID: <508269.patch.38e335db8a7d@nixpkgs.nixlore.dev>
In-Reply-To: <508269@nixpkgs.nixlore.dev>
References: <508269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508269/commits/38e335db8a7db1d05e0c85ae12f4920cd36cc5ae
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bio-gappa/fix-cstdint.patch | 12 ++++++++++++
 pkgs/by-name/bi/bio-gappa/package.nix       | 10 ++++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bi/bio-gappa/fix-cstdint.patch

diff --git a/pkgs/by-name/bi/bio-gappa/fix-cstdint.patch b/pkgs/by-name/bi/bio-gappa/fix-cstdint.patch
new file mode 100644
index 000000000000..82b078f3e58b
--- /dev/null
+++ b/pkgs/by-name/bi/bio-gappa/fix-cstdint.patch
@@ -0,0 +1,12 @@
+diff --git a/libs/CLI11/include/CLI/Validators.hpp b/libs/CLI11/include/CLI/Validators.hpp
+index 536f8a6..3371905 100644
+--- a/libs/CLI11/include/CLI/Validators.hpp
++++ b/libs/CLI11/include/CLI/Validators.hpp
+@@ -18,6 +18,7 @@
+ // Could be swapped for filesystem in C++17
+ #include <sys/stat.h>
+ #include <sys/types.h>
++#include <cstdint>
+ 
+ namespace CLI {
+ 
diff --git a/pkgs/by-name/bi/bio-gappa/package.nix b/pkgs/by-name/bi/bio-gappa/package.nix
index 1817be15227b..38f1de2b7f60 100644
--- a/pkgs/by-name/bi/bio-gappa/package.nix
+++ b/pkgs/by-name/bi/bio-gappa/package.nix
@@ -8,6 +8,7 @@
   libz,
   bzip2,
   xz,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,8 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     xz
   ];
 
-  # CMake 2.8.7 is deprecated and is no longer supported by CMake > 4
-  # https://github.com/NixOS/nixpkgs/issues/445447
+  patches = [
+    ./fix-cstdint.patch
+  ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt --replace-fail \
       "cmake_minimum_required (VERSION 2.8.7 FATAL_ERROR)" \
@@ -52,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = !stdenv.hostPlatform.isDarwin; # skip on Darwin - missing /libz.1.dylib in sandbox
+
   meta = {
     homepage = "https://github.com/lczech/gappa";
     description = "Toolkit for analyzing and visualizing phylogenetic (placement) data";
