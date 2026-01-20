From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scalp: fix build with gcc 15
Date: Tue, 20 Jan 2026 22:40:47 +0000
Message-ID: <482099.patch.c7c934874b3a@nixpkgs.nixlore.dev>
In-Reply-To: <482099@nixpkgs.nixlore.dev>
References: <482099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482099/commits/c7c934874b3a32eacdae8828e47e4f04cff1fd98
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scalp/package.nix b/pkgs/by-name/sc/scalp/package.nix
index 643fe77fd49d..f574d7467d8c 100644
--- a/pkgs/by-name/sc/scalp/package.nix
+++ b/pkgs/by-name/sc/scalp/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
+    sed -i "1i\#include <cstdint>" src/ScaLP/Solver.cpp
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required (VERSION 3.3.2)" "cmake_minimum_required (VERSION 3.5)" \
       --replace-fail "\''$ORIGIN" "\''${CMAKE_INSTALL_PREFIX}/lib" \
