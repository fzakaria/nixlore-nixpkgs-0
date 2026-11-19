From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] cudaPackages.tensorrt: fix componentized CMake exports
Date: Thu, 19 Nov 2026 18:17:09 +0000
Message-ID: <590547.patch.d725b1bc5d3c@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/d725b1bc5d3cdb0db59adf9a7f36eb568f191360
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/cuda-modules/packages/tensorrt.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 1da6635e4fc3..0298ab315651 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -165,7 +165,7 @@ buildRedist (
       mv --verbose "''${!outputDev:?}/cmake" "''${!outputDev:?}/lib/cmake/TensorRT-Enterprise"
 
       nixLog "patching CMake package configuration files to use absolute paths to outputs"
-      for cmakeFile in "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-EnterpriseTargets*.cmake; do
+      for cmakeFile in "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-Enterprise*Targets*.cmake; do
         substituteInPlace "$cmakeFile" \
           --replace-quiet '${"$"}{_IMPORT_PREFIX}/bin' "''${!outputBin:?}/bin" \
           --replace-quiet '${"$"}{_IMPORT_PREFIX}/include' "''${!outputInclude:?}/include" \
@@ -177,8 +177,13 @@ buildRedist (
       done
       unset -v cmakeFile
     ''
-    # We remove the Windows libraries in postInstall; drop the checks CMake performs to ensure they exist.
-    + optionalString (tensorrtAtLeast "11.2.1") ''
+    # In 11.5, the Windows libraries have their own optional component. Remove its targets along with the libraries.
+    + optionalString (tensorrtAtLeast "11.5") ''
+      nixLog "removing CMake targets for Windows libraries"
+      rm --verbose "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-Enterprise-WinBuilderResourceTargets*.cmake
+    ''
+    # Earlier versions put the Windows libraries in the main export. Drop its checks for the removed files.
+    + optionalString (tensorrtAtLeast "11.2.1" && tensorrtOlder "11.5") ''
       nixLog "removing CMake import checks for Windows libraries"
       sed -i '/_cmake_import_check_.*TRT::[A-Za-z_]*_win_/d' \
         "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-EnterpriseTargets-*.cmake
