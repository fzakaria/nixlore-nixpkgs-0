From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] badvpn: enable structuredAttrs
Date: Mon, 23 Nov 2026 15:08:36 +0000
Message-ID: <592153.patch.096a778fce3d@nixpkgs.nixlore.dev>
In-Reply-To: <592153@nixpkgs.nixlore.dev>
References: <592153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592153/commits/096a778fce3d0b94defe2f11027e07f8aa8fd81b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badvpn/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/badvpn/package.nix b/pkgs/by-name/ba/badvpn/package.nix
index 9d3176914abe..380318a30efc 100644
--- a/pkgs/by-name/ba/badvpn/package.nix
+++ b/pkgs/by-name/ba/badvpn/package.nix
@@ -32,17 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
   ];
 
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE="
+    "-DCMAKE_C_FLAGS=-O3 ${lib.optionalString (!debug) "-DNDEBUG"}"
+  ];
+
   preConfigure = ''
     find . -name '*.sh' -exec sed -e 's@#!/bin/sh@${stdenv.shell}@' -i '{}' ';'
     find . -name '*.sh' -exec sed -e 's@#!/bin/bash@${bash}/bin/bash@' -i '{}' ';'
-    cmakeFlagsArray=("-DCMAKE_BUILD_TYPE=" "-DCMAKE_C_FLAGS=-O3 ${
-      lib.optionalString (!debug) "-DNDEBUG"
-    }");
     sed -e \
       's/cmake_minimum_required(VERSION 2[.]8)/cmake_minimum_required(VERSION 3.5)/' \
       -i CMakeLists.txt
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Set of network-related (mostly VPN-related) tools";
     homepage = "https://github.com/ambrop72/badvpn";
