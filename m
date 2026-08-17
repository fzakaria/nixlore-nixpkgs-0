From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] intel-npu-driver: 1.28.0 -> 1.35.0
Date: Mon, 17 Aug 2026 03:12:59 +0000
Message-ID: <553510.patch.14cc61eebf5f@nixpkgs.nixlore.dev>
In-Reply-To: <553510@nixpkgs.nixlore.dev>
References: <553510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553510/commits/14cc61eebf5fe8f81879e9295c76d2eb1db18c66
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest upstream release and fix the build by:

- Use pkg-config to discover nixpkgs' Level Zero.
- Use flag -Wno-error=missing-field-initializers, because nixpkgs'
newer Level Zero headers extend the dispatch tables beyond the
version currently initialized by the driver.
---
 pkgs/by-name/in/intel-npu-driver/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index 4ea78a1b5775..71b4b0c17b26 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -7,19 +7,20 @@
   cmake,
   git,
   level-zero,
+  pkg-config,
   fetchFromGitHub,
 }:
 
 stdenv.mkDerivation rec {
   pname = "intel-npu-driver";
-  version = "1.28.0";
+  version = "1.35.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "linux-npu-driver";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-aH7npJompKYlyq2RPXHn/lflQ1C/yYcTp2K+6kX/L0w=";
+    hash = "sha256-n23yb6ZEJ7bfLactFixBQTcRlSIsVMOJ1QESoHLIhPg=";
   };
 
   buildInputs = [
@@ -31,8 +32,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=missing-field-initializers";
+
   outputs = [
     "out"
     "validation"
@@ -40,9 +44,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    rm -rf third_party/level-zero
     rm third_party/cmake/level-zero.cmake
-    rm third_party/cmake/FindLevelZero.cmake
 
     substituteInPlace third_party/yaml-cpp/CMakeLists.txt --replace-fail \
       "cmake_minimum_required" \
@@ -50,7 +52,8 @@ stdenv.mkDerivation rec {
 
     substituteInPlace third_party/CMakeLists.txt --replace-fail \
       "include(cmake/level-zero.cmake)" \
-      ""
+      "include(cmake/FindLevelZero.cmake)" \
+
     substituteInPlace third_party/level-zero-npu-extensions/ze_graph_ext.h --replace-fail \
     "#include \"ze_api.h\"" \
     "#include <level_zero/ze_api.h>"
