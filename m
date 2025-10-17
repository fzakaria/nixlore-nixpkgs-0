From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] QuadProgpp: fix cmake-4 build
Date: Fri, 17 Oct 2025 21:16:27 +0000
Message-ID: <453042.patch.0ce964a8b273@nixpkgs.nixlore.dev>
In-Reply-To: <453042@nixpkgs.nixlore.dev>
References: <453042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453042/commits/0ce964a8b273893dfff8c54b67704f330012b73e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build on cmake-4 fails as
https://hydra.nixos.org/build/308951858:

    CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
      Compatibility with CMake < 3.5 has been removed from CMake.
---
 pkgs/by-name/qu/QuadProgpp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/qu/QuadProgpp/package.nix b/pkgs/by-name/qu/QuadProgpp/package.nix
index d7306f01ba98..35bab2a1eec9 100644
--- a/pkgs/by-name/qu/QuadProgpp/package.nix
+++ b/pkgs/by-name/qu/QuadProgpp/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation {
     cmake
   ];
 
+  postPatch = ''
+    # Inline https://github.com/liuq/QuadProgpp/pull/32
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.0)' \
+      'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   meta = with lib; {
     description = "C++ library for Quadratic Programming";
     longDescription = ''
