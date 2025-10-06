From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunarr: backport `cmake-4` incompatibility
Date: Mon, 06 Oct 2025 20:42:25 +0000
Message-ID: <449247.patch.bc5b354ef0d3@nixpkgs.nixlore.dev>
In-Reply-To: <449247@nixpkgs.nixlore.dev>
References: <449247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449247/commits/bc5b354ef0d3ac551c11450b125f66a381d04f4e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the upstream fix the build fails as:

    libunarr> CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
    libunarr>   Compatibility with CMake < 3.5 has been removed from CMake.
---
 pkgs/by-name/li/libunarr/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libunarr/package.nix b/pkgs/by-name/li/libunarr/package.nix
index 2ea5d3025a24..bb5d2e88092f 100644
--- a/pkgs/by-name/li/libunarr/package.nix
+++ b/pkgs/by-name/li/libunarr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   cmake,
 }:
 
@@ -14,6 +15,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-Mo76BOqZbdOJFrEkeozxdqwpuFyvkhdONNMZmN5BdNI=";
   };
 
+  patches = [
+    # cmake-4 compatibility:
+    #   https://github.com/selmf/unarr/pull/30
+    (fetchpatch {
+      name = "cmake-4.patch";
+      url = "https://github.com/selmf/unarr/commit/1df8ab3d281409e9fe6bed8bf485976bb47f5bef.patch";
+      hash = "sha256-u3shRgtRcHYxvXAHmYyQH1HLYV1PgWaJBY7BZCOYiL4=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace CMakeLists.txt \
       --replace "-flto" "" \
