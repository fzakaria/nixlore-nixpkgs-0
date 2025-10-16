From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blas-reference: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 19:26:51 +0000
Message-ID: <452693.patch.0efc7281d791@nixpkgs.nixlore.dev>
In-Reply-To: <452693@nixpkgs.nixlore.dev>
References: <452693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452693/commits/0efc7281d7910a7d3dec3129277d687497b98f7f
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CMake 4 is no longer retro compatible with versions < 3.5
---
 pkgs/by-name/bl/blas-reference/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bl/blas-reference/package.nix b/pkgs/by-name/bl/blas-reference/package.nix
index 155e23add196..326b7e7fe4e2 100644
--- a/pkgs/by-name/bl/blas-reference/package.nix
+++ b/pkgs/by-name/bl/blas-reference/package.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ] ++ lib.optional blas64 "-DBUILD_INDEX64=ON";
 
+  # CMake 4 is no longer retro compatible with versions < 3.5
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 3.2)" \
+      "cmake_minimum_required(VERSION 3.5)"
+  '';
+
   postInstall =
     let
       canonicalExtension =
