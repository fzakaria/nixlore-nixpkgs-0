From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] scalapack: propagate blas and lapack
Date: Tue, 23 Sep 2025 07:18:28 +0000
Message-ID: <445431.patch.e6bb9a1e55ce@nixpkgs.nixlore.dev>
In-Reply-To: <445431@nixpkgs.nixlore.dev>
References: <445431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445431/commits/e6bb9a1e55ceef1d987603cba73364a56220bc7e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagation of blas and lapack is required by scalapack.pc.
---
 pkgs/by-name/sc/scalapack/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scalapack/package.nix b/pkgs/by-name/sc/scalapack/package.nix
index 8b1952822fb2..9954463fe830 100644
--- a/pkgs/by-name/sc/scalapack/package.nix
+++ b/pkgs/by-name/sc/scalapack/package.nix
@@ -57,12 +57,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [ cmake ];
+
   nativeCheckInputs = [ mpiCheckPhaseHook ];
-  buildInputs = [
+
+  propagatedBuildInputs = [
     blas
     lapack
+    mpi
   ];
-  propagatedBuildInputs = [ mpi ];
 
   # xslu and xsllt tests seem to time out on x86_64-darwin.
   # this line is left so those who force installation on x86_64-darwin can still build
