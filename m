From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] onnx: clean nanobind use
Date: Sun, 10 May 2026 00:22:01 +0000
Message-ID: <518530.patch.919ea24b9a31@nixpkgs.nixlore.dev>
In-Reply-To: <518530@nixpkgs.nixlore.dev>
References: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530/commits/919ea24b9a31642dce2b5dd6d08c57826be5a020
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnx/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
index 31adc3753a6c..7578ccc86a3b 100644
--- a/pkgs/by-name/on/onnx/package.nix
+++ b/pkgs/by-name/on/onnx/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   # for the CMake files.
   buildInputs = [
     protobuf
+    python3Packages.nanobind
     python3Packages.protobuf
   ];
 
@@ -77,8 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     ONNX_ML = "1";
     ONNX_NAMESPACE = "onnx";
     ONNX_USE_PROTOBUF_SHARED_LIBS = "1";
-
-    nanobind_DIR = "${python3Packages.nanobind}/${python.sitePackages}/nanobind/cmake";
   };
 
   cmakeFlags = mapAttrsToList cmakeFeature finalAttrs.env;
