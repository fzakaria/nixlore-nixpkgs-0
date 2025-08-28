From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/99] cudaPackages.cudnn-frontend: clean up expression
Date: Thu, 28 Aug 2025 00:23:52 +0000
Message-ID: <437723.patch.48eda7fc1f74@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/48eda7fc1f74ec94ac3cd6a773f233909e48fcc5
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../packages/cudnn-frontend/package.nix       | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 1be759846e44..79a19e321b39 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -7,6 +7,7 @@
   cuda_cudart,
   cuda_nvcc,
   cuda_nvrtc,
+  cudaNamePrefix,
   cudnn,
   fetchFromGitHub,
   gitUpdater,
@@ -16,6 +17,7 @@
   nlohmann_json,
 }:
 let
+  inherit (lib) licenses maintainers teams;
   inherit (lib.lists) optionals;
   inherit (lib.strings)
     cmakeBool
@@ -25,6 +27,12 @@ let
 in
 # TODO(@connorbaker): This should be a hybrid C++/Python package.
 backendStdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
+  name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
+
   pname = "cudnn-frontend";
   version = "1.9.0";
 
@@ -45,9 +53,9 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   # nlohmann_json should be the only vendored dependency.
   postPatch = ''
-    echo "patching source to use nlohmann_json from nixpkgs"
-    rm -rf include/cudnn_frontend/thirdparty/nlohmann
-    rmdir include/cudnn_frontend/thirdparty
+    nixLog "patching source to use nlohmann_json from nixpkgs"
+    rm -rfv include/cudnn_frontend/thirdparty/nlohmann
+    rmdir -v include/cudnn_frontend/thirdparty
     substituteInPlace include/cudnn_frontend_utils.h \
       --replace-fail \
         '#include "cudnn_frontend/thirdparty/nlohmann/json.hpp"' \
@@ -119,14 +127,14 @@ backendStdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "A c++ wrapper for the cudnn backend API";
     homepage = "https://github.com/NVIDIA/cudnn-frontend";
-    license = lib.licenses.mit;
+    license = licenses.mit;
     # TODO(@connorbaker): How tightly coupled is this library to specific cuDNN versions?
     # Should it be marked as broken if it doesn't match our expected version?
     platforms = [
       "aarch64-linux"
       "x86_64-linux"
     ];
-    maintainers = with lib.maintainers; [ connorbaker ];
-    teams = [ lib.teams.cuda ];
+    maintainers = [ maintainers.connorbaker ];
+    teams = [ teams.cuda ];
   };
 })
