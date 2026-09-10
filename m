From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vectorscan: remove obsolete cross build workaround
Date: Thu, 10 Sep 2026 22:50:37 +0000
Message-ID: <562009.patch.31ee073301c6@nixpkgs.nixlore.dev>
In-Reply-To: <562009@nixpkgs.nixlore.dev>
References: <562009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562009/commits/31ee073301c610b88a36791dcb3bd705b617e474
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/VectorCamp/vectorscan/commit/44dc317d9d278cb6b2cacb43d33a1ab3b9197463
---
 pkgs/by-name/ve/vectorscan/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 69b95fb82bd6..f34100205caf 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -31,9 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "includedir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@" "includedir=@CMAKE_INSTALL_INCLUDEDIR@"
     substituteInPlace cmake/cflags-generic.cmake \
       --replace-fail "-Werror" ""
-    substituteInPlace cmake/build_wrapper.sh \
-      --replace-fail 'nm' '${stdenv.cc.targetPrefix}nm' \
-      --replace-fail 'objcopy' '${stdenv.cc.targetPrefix}objcopy'
   '';
 
   nativeBuildInputs = [
