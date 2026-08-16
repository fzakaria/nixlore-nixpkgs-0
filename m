From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-npu-driver: 1.28.0 -> 1.35.0
Date: Sun, 16 Aug 2026 19:00:14 +0000
Message-ID: <553404.patch.6382018e719d@nixpkgs.nixlore.dev>
In-Reply-To: <553404@nixpkgs.nixlore.dev>
References: <553404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553404/commits/6382018e719d5ac2903f7a5c32059ad3da062a1f
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-npu-driver/package.nix | 21 +++++++-------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index 86ffd91c198e..683746f3692a 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -4,6 +4,7 @@
   udev,
   openssl,
   boost,
+  pkg-config,
   cmake,
   level-zero,
   fetchFromGitHub,
@@ -11,14 +12,14 @@
 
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
@@ -30,8 +31,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
-
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-missing-field-initializers";
+  };
   outputs = [
     "out"
     "validation"
@@ -39,17 +43,6 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    rm -rf third_party/level-zero
-    rm third_party/cmake/level-zero.cmake
-    rm third_party/cmake/FindLevelZero.cmake
-
-    substituteInPlace third_party/yaml-cpp/CMakeLists.txt --replace-fail \
-      "cmake_minimum_required" \
-      "# cmake_minimum_required"
-
-    substituteInPlace third_party/CMakeLists.txt --replace-fail \
-      "include(cmake/level-zero.cmake)" \
-      ""
     substituteInPlace third_party/level-zero-npu-extensions/ze_graph_ext.h --replace-fail \
     "#include \"ze_api.h\"" \
     "#include <level_zero/ze_api.h>"
