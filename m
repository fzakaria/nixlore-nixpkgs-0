From: "Nathan Ringo" <me@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: fix CUDA patch
Date: Sun, 14 Sep 2025 20:46:44 +0000
Message-ID: <442994.patch.f28f9bb4a4a2@nixpkgs.nixlore.dev>
In-Reply-To: <442994@nixpkgs.nixlore.dev>
References: <442994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442994/commits/f28f9bb4a4a279b6cccab9dc87875cec9da12de0
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index e59579ea8b33..d0e0b2418b1e 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -107,8 +107,8 @@ buildPythonPackage rec {
     + lib.optionalString cudaSupport ''
       substituteInPlace tinygrad/runtime/support/compiler_cuda.py \
         --replace-fail \
-        ', "-I/usr/local/cuda/include", "-I/usr/include", "-I/opt/cuda/include/"' \
-        ', "-I${lib.getDev cudaPackages.cuda_cudart}/include/"'
+        '"-I/usr/local/cuda/include", "-I/usr/include", "-I/opt/cuda/include"' \
+        '"-I${lib.getDev cudaPackages.cuda_cudart}/include/"'
     ''
     + lib.optionalString rocmSupport ''
       substituteInPlace tinygrad/runtime/autogen/hip.py \
