From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.tensorrt: clean up expression
Date: Fri, 28 Nov 2025 14:29:22 +0000
Message-ID: <465955.patch.7eb6ea8e657f@nixpkgs.nixlore.dev>
In-Reply-To: <465955@nixpkgs.nixlore.dev>
References: <465955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465955/commits/7eb6ea8e657f33786754919372c828495033c184
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit d02eb46bfbfbc059d91dca35ec4334cc047ffb64)
---
 .../python-modules/tensorrt/default.nix       | 35 ++++++++++++++-----
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
index 86580550c7af..4f5a2d22f4f9 100644
--- a/pkgs/development/python-modules/tensorrt/default.nix
+++ b/pkgs/development/python-modules/tensorrt/default.nix
@@ -7,12 +7,21 @@
   stdenv,
 }:
 let
-  inherit (cudaPackages.tensorrt) src pname version;
+  inherit (cudaPackages.tensorrt)
+    meta
+    pname
+    src
+    version
+    ;
   inherit (lib.versions) major minor;
   inherit (stdenv.hostPlatform) parsed;
 in
 buildPythonPackage {
-  inherit pname version;
+  # Make sure to add the cudaNamePrefix tag since we're not using cudaPackages.buildRedist but this is a
+  # redistributable.
+  pname = "${cudaPackages.cudaNamePrefix}-${pname}";
+
+  inherit version;
 
   src =
     let
@@ -31,17 +40,27 @@ buildPythonPackage {
   ];
 
   buildInputs = [
-    cudaPackages.cudnn
     cudaPackages.tensorrt
   ];
 
   pythonImportsCheck = [ "tensorrt" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python bindings for TensorRT, a high-performance deep learning interface";
-    homepage = "https://developer.nvidia.com/tensorrt";
-    license = licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    broken = !(cudaPackages ? tensorrt) || !(cudaPackages ? cudnn);
+
+    # Explicitly inherit from TensorRT's meta to avoid pulling in attributes added by stdenv.mkDerivation.
+    inherit (meta)
+      badPlatforms
+      broken
+      changelog
+      downloadPage
+      homepage
+      license
+      longDescription
+      maintainers
+      platforms
+      sourceProvenance
+      teams
+      ;
   };
 }
