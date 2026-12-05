From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libccd: build with double precision
Date: Sat, 05 Dec 2026 12:55:22 +0000
Message-ID: <597916.patch.7131e76663c3@nixpkgs.nixlore.dev>
In-Reply-To: <597916@nixpkgs.nixlore.dev>
References: <597916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597916/commits/7131e76663c3f5e8bcc91dcc62b9e1c028bc6ada
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix for dartsim:
/build/source/dart/collision/fcl/FCLCollisionDetector.cpp:80:6: error: #error "FCL's libccd is single precision (CCD_SINGLE), which causes momentum drift on shallow contacts and weaker soft-contact push recovery. Rebuild libccd with -DENABLE_DOUBLE_PRECISION=ON and FCL against it (FreeBSD math/libccd: DOUBLE_PECISION, the port's spelling; vcpkg: ccd[double-precision]), or configure DART with -DDART_ALLOW_SINGLE_PRECISION_LIBCCD=ON."

(cherry picked from commit 6a525d07388054b5405b74669615ae15ddc4c79b)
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
