From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librealsense: modernize, remove `cudatoolkit`
Date: Wed, 23 Sep 2026 05:20:00 +0000
Message-ID: <566082.patch.3038d7e8d407@nixpkgs.nixlore.dev>
In-Reply-To: <566082@nixpkgs.nixlore.dev>
References: <566082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566082/commits/3038d7e8d4074939a15d16026c5c70ca784518b4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/librealsense/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/librealsense/package.nix b/pkgs/by-name/li/librealsense/package.nix
index 8c5e71d0396e..801a0eed6991 100644
--- a/pkgs/by-name/li/librealsense/package.nix
+++ b/pkgs/by-name/li/librealsense/package.nix
@@ -28,18 +28,20 @@
   enableGUI ? false,
 }:
 
-assert cudaSupport -> (cudaPackages ? cudatoolkit && cudaPackages.cudatoolkit != null);
 assert enablePython -> pythonPackages != null;
 assert enableGUI -> enableExamples;
 
 let
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
 in
 
-stdenv'.mkDerivation rec {
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "librealsense";
   version = "2.57.7";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
@@ -48,8 +50,8 @@ stdenv'.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "realsenseai";
     repo = "librealsense";
-    rev = "v${version}";
-    sha256 = "sha256-d/FkvnUa7CqW25ZG8PY9+cd7uRL4zC1Md/JT8B/qAKU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d/FkvnUa7CqW25ZG8PY9+cd7uRL4zC1Md/JT8B/qAKU=";
   };
 
   buildInputs = [
@@ -57,7 +59,10 @@ stdenv'.mkDerivation rec {
     gcc.cc.lib
     nlohmann_json
   ]
-  ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvcc
+  ]
   ++ lib.optionals enablePython (
     with pythonPackages;
     [
@@ -193,4 +198,4 @@ stdenv'.mkDerivation rec {
     platforms = lib.platforms.unix;
     mainProgram = if enableGUI then "realsense-viewer" else "rs-enumerate-devices";
   };
-}
+})
