From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fflas-ffpack: build with Accelerate on darwin
Date: Tue, 19 May 2026 08:16:32 +0000
Message-ID: <521859.patch.ea70c11855fd@nixpkgs.nixlore.dev>
In-Reply-To: <521859@nixpkgs.nixlore.dev>
References: <521859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521859/commits/ea70c11855fda900fc8edbca6ea6c87d93cd3dc4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/fflas-ffpack/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/fflas-ffpack/package.nix b/pkgs/by-name/ff/fflas-ffpack/package.nix
index 6bd573e884b0..d35baac50659 100644
--- a/pkgs/by-name/ff/fflas-ffpack/package.nix
+++ b/pkgs/by-name/ff/fflas-ffpack/package.nix
@@ -52,15 +52,24 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     givaro
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     blas
     lapack
   ];
 
   configureFlags = [
+    "--without-archnative"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     "--with-blas-libs=-lcblas"
     "--with-lapack-libs=-llapacke"
-    "--without-archnative"
   ];
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    configureFlagsArray+=(--with-blas-libs="-framework Accelerate")
+  '';
+
   doCheck = true;
 
   meta = {
