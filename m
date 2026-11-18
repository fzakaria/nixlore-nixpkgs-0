From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fftw: add withStatic flag
Date: Wed, 18 Nov 2026 21:53:16 +0000
Message-ID: <590091.patch.5c848855cf98@nixpkgs.nixlore.dev>
In-Reply-To: <590091@nixpkgs.nixlore.dev>
References: <590091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590091/commits/5c848855cf985409ddaf1af01d9647dfc4693ebe
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for packages that need a static lib
---
 pkgs/by-name/ff/fftw/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ff/fftw/package.nix b/pkgs/by-name/ff/fftw/package.nix
index a706799bf693..6af8ccd0264e 100644
--- a/pkgs/by-name/ff/fftw/package.nix
+++ b/pkgs/by-name/ff/fftw/package.nix
@@ -9,6 +9,7 @@
   enableMpi ? false,
   mpi,
   withDoc ? stdenv.cc.isGNU,
+  withStatic ? false,
   testers,
 }:
 
@@ -80,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
     #   https://github.com/spack/spack/pull/29279
     "MPILIBS=-lmpi"
   ]
+  ++ lib.optionals withStatic [
+    "--enable-static"
+    "--disable-shared"
+  ]
   # doc generation causes Fortran wrapper generation which hard-codes gcc
   ++ lib.optional (!withDoc) "--disable-doc";
 
