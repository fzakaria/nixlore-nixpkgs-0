From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-npu-driver: fix validation driver discovery
Date: Mon, 26 Oct 2026 16:49:23 +0000
Message-ID: <579299.patch.51b1f43b8d8c@nixpkgs.nixlore.dev>
In-Reply-To: <579299@nixpkgs.nixlore.dev>
References: <579299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579299/commits/51b1f43b8d8c53a8e9399add92685f7dbdb530a0
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use makeWrapper to set the correct LD_LIBRARY_PATH

Closes: #520724
---
 pkgs/by-name/in/intel-npu-driver/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index ebfe6d18ba25..e6de7d525c4b 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -8,6 +8,7 @@
   git,
   level-zero,
   pkg-config,
+  makeWrapper,
   fetchFromGitHub,
 }:
 
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    makeWrapper
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=missing-field-initializers";
@@ -55,8 +57,8 @@ stdenv.mkDerivation rec {
       "include(cmake/FindLevelZero.cmake)"
 
     substituteInPlace third_party/level-zero-npu-extensions/ze_graph_ext.h --replace-fail \
-    "#include \"ze_api.h\"" \
-    "#include <level_zero/ze_api.h>"
+      "#include \"ze_api.h\"" \
+      "#include <level_zero/ze_api.h>"
 
     substituteInPlace validation/{kmd-test,umd-test}/CMakeLists.txt --replace-fail \
       "COMPONENT validation-npu" \
@@ -73,6 +75,12 @@ stdenv.mkDerivation rec {
     cmake --install . --component fw-npu
   '';
 
+  postFixup = ''
+    for binary in "$validation"/bin/*; do
+      wrapProgram "$binary" --prefix LD_LIBRARY_PATH : "$out/lib"
+    done
+  '';
+
   meta = {
     homepage = "https://github.com/intel/linux-npu-driver";
     description = "Intel NPU (Neural Processing Unit) Standalone Driver";
