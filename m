From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nvmath-python: remove usage of `cudatoolkit`
Date: Thu, 03 Sep 2026 01:03:26 +0000
Message-ID: <559335.patch.1c61a4892173@nixpkgs.nixlore.dev>
In-Reply-To: <559335@nixpkgs.nixlore.dev>
References: <559335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559335/commits/1c61a489217344af39451cd88fda0b1d34cee1f3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/nvmath-python/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nvmath-python/default.nix b/pkgs/development/python-modules/nvmath-python/default.nix
index 372194323841..86176121cc59 100644
--- a/pkgs/development/python-modules/nvmath-python/default.nix
+++ b/pkgs/development/python-modules/nvmath-python/default.nix
@@ -42,7 +42,6 @@ buildPythonPackage.override { stdenv = cudaPackages_13_1.backendStdenv; } (final
   '';
 
   build-system = [
-    cudaPackages_13_1.cudatoolkit
     cython
     setuptools
     tomli
@@ -56,11 +55,11 @@ buildPythonPackage.override { stdenv = cudaPackages_13_1.backendStdenv; } (final
   ];
 
   nativeBuildInputs = [
-    cudaPackages_13_1.cudatoolkit
+    cudaPackages_13_1.cuda_nvcc
   ];
 
   buildInputs = [
-    cudaPackages_13_1.cudatoolkit
+    cudaPackages_13_1.cuda_cudart
   ];
 
   pythonImportsCheck = [
