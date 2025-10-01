From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] symengine: fix downstream build with cmake v4
Date: Wed, 01 Oct 2025 05:36:50 +0000
Message-ID: <447644.patch.8fc576329f9b@nixpkgs.nixlore.dev>
In-Reply-To: <447644@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644/commits/8fc576329f9bbe0a04937e31a0f9b5945392fd78
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

symengine set cmake_minimum_required in SymEngineConfig.cmake module.
Upgradding it's minimal required version fix downstream build with cmake
v4.
---
 pkgs/by-name/sy/symengine/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/sy/symengine/package.nix b/pkgs/by-name/sy/symengine/package.nix
index daab705848d1..5b55cbe4a867 100644
--- a/pkgs/by-name/sy/symengine/package.nix
+++ b/pkgs/by-name/sy/symengine/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   gmp,
   flint,
@@ -26,6 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  # upgrade supported cmake version in SymEngineConfig.cmake
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/symengine/symengine/commit/c149b874b8ff947e51e8e58670a0d37daf588f86.patch?full_index=1";
+      hash = "sha256-LqkJRPdsbE8OE8G6AkpWX9B+GqnOQjUNPHpKKIcCL3Q=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/symengine/symengine/commit/186f72e208220efd12362c336a49378076f63f30.patch?full_index=1";
+      hash = "sha256-CuQra9K3MTxm8M0bt3LooJz9HgW0/Jy6ydRBCvEgkO4=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
