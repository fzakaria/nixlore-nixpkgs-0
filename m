From: =?utf-8?q?P=C3=A9ter_S=C3=A1rk=C3=B6zi?= <xmisterhu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coin3d: Fix cmake 4 build
Date: Tue, 14 Oct 2025 09:11:20 +0000
Message-ID: <451909.patch.2396fbd77df7@nixpkgs.nixlore.dev>
In-Reply-To: <451909@nixpkgs.nixlore.dev>
References: <451909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451909/commits/2396fbd77df71dc954a5c80fe60f8ac6efc5841b
X-GitHub-Login: Xmister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update cmake minimum version requirement in CMakeLists.txt.
---
 pkgs/by-name/co/coin3d/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
index 3e3d42799c5c..136b9142a450 100644
--- a/pkgs/by-name/co/coin3d/package.nix
+++ b/pkgs/by-name/co/coin3d/package.nix
@@ -31,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ "-DCOIN_USE_CPACK=OFF" ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.0...3.31)' \
+      'cmake_minimum_required(VERSION 3.31)'
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/coin3d/coin";
     description = "High-level, retained-mode toolkit for effective 3D graphics development";
