From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_cudart: move *.pc file to lib/pkgconfig
Date: Thu, 31 Jul 2025 23:21:22 +0000
Message-ID: <429979.patch.52fb9ff20eec@nixpkgs.nixlore.dev>
In-Reply-To: <429979@nixpkgs.nixlore.dev>
References: <429979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429979/commits/52fb9ff20eecd6a39358338979120aa627d24df8
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix
index 18d51bd2774d..d95b014cdca6 100644
--- a/pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix
@@ -29,6 +29,7 @@ prevAttrs: {
     '';
 
   postFixup = prevAttrs.postFixup or "" + ''
+    mv "''${!outputDev}/share" "''${!outputDev}/lib"
     moveToOutput lib/stubs "$stubs"
     ln -s "$stubs"/lib/stubs/* "$stubs"/lib/
     ln -s "$stubs"/lib/stubs "''${!outputLib}/lib/stubs"
