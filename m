From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] libsForQt5.quickflux: Fix CMake 4 compatibility
Date: Fri, 10 Oct 2025 22:34:09 +0000
Message-ID: <450821.patch.338973affa34@nixpkgs.nixlore.dev>
In-Reply-To: <450821@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821/commits/338973affa344c347e3a42de2710bc41817d2d38
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quickflux/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/quickflux/default.nix b/pkgs/development/libraries/quickflux/default.nix
index be38b2f1b01a..47595751bf6b 100644
--- a/pkgs/development/libraries/quickflux/default.nix
+++ b/pkgs/development/libraries/quickflux/default.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail 'quickflux STATIC' 'quickflux' \
       --replace-fail 'DESTINATION include' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}'
+
+    # Fix CMake 4 compat
+    # https://github.com/benlau/quickflux/pull/37
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 3.0.0)' 'cmake_minimum_required(VERSION 3.10)'
   '';
 
   strictDeps = true;
