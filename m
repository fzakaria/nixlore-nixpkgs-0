From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] libccd: build with double precision
Date: Wed, 04 Nov 2026 13:26:49 +0000
Message-ID: <583190.patch.c70acb1ba323@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/c70acb1ba323e1438a1c1f512264968f0c3df7b1
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix for dartsim:
/build/source/dart/collision/fcl/FCLCollisionDetector.cpp:80:6: error: #error "FCL's libccd is single precision (CCD_SINGLE), which causes momentum drift on shallow contacts and weaker soft-contact push recovery. Rebuild libccd with -DENABLE_DOUBLE_PRECISION=ON and FCL against it (FreeBSD math/libccd: DOUBLE_PECISION, the port's spelling; vcpkg: ccd[double-precision]), or configure DART with -DDART_ALLOW_SINGLE_PRECISION_LIBCCD=ON."
---
 pkgs/by-name/li/libccd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libccd/package.nix b/pkgs/by-name/li/libccd/package.nix
index fb2dbdbf9246..58fc2c439f35 100644
--- a/pkgs/by-name/li/libccd/package.nix
+++ b/pkgs/by-name/li/libccd/package.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_DOUBLE_PRECISION" true)
+  ];
+
   meta = {
     description = "Library for collision detection between two convex shapes";
     homepage = "https://github.com/danfis/libccd";
