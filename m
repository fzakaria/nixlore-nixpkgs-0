From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-redis: fix build failure with cmake 4
Date: Sat, 18 Oct 2025 22:52:43 +0000
Message-ID: <453353.patch.9b7a28894745@nixpkgs.nixlore.dev>
In-Reply-To: <453353@nixpkgs.nixlore.dev>
References: <453353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453353/commits/9b7a288947451982c405279f0a78474cc5cc85ce
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CMake 4 is no longer retro compatible with versions < 3.5
---
 pkgs/by-name/cp/cpp-redis/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cp/cpp-redis/package.nix b/pkgs/by-name/cp/cpp-redis/package.nix
index 0d99b8069179..88b099eb0f0e 100644
--- a/pkgs/by-name/cp/cpp-redis/package.nix
+++ b/pkgs/by-name/cp/cpp-redis/package.nix
@@ -27,6 +27,14 @@ stdenv.mkDerivation rec {
     ./01-fix-sleep_for.patch
   ];
 
+  # CMake 2.8.7 is deprecated and is no longer supported by CMake > 4
+  # https://github.com/NixOS/nixpkgs/issues/445447
+  postPatch = ''
+    substituteInPlace CMakeLists.txt tacopie/CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8.7)" \
+      "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "C++11 Lightweight Redis client: async, thread-safe, no dependency, pipelining, multi-platform";
     homepage = "https://github.com/cpp-redis/cpp_redis";
