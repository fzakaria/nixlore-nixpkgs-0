From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] scalapack: remove hardeningDisable option stackprotector
Date: Tue, 23 Sep 2025 07:18:26 +0000
Message-ID: <445431.patch.89b4db03cf6b@nixpkgs.nixlore.dev>
In-Reply-To: <445431@nixpkgs.nixlore.dev>
References: <445431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445431/commits/89b4db03cf6b3923edf675ac32e5e1905abd7c66
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardening disable stackprotector is no longer needed
to pass the build on aarch64-darwin.
---
 pkgs/by-name/sc/scalapack/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalapack/package.nix b/pkgs/by-name/sc/scalapack/package.nix
index d5305f78703e..433049fff143 100644
--- a/pkgs/by-name/sc/scalapack/package.nix
+++ b/pkgs/by-name/sc/scalapack/package.nix
@@ -57,9 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     lapack
   ];
   propagatedBuildInputs = [ mpi ];
-  hardeningDisable = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
-    "stackprotector"
-  ];
 
   # xslu and xsllt tests seem to time out on x86_64-darwin.
   # this line is left so those who force installation on x86_64-darwin can still build
