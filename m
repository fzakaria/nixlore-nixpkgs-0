From: "Martin Seller" <martin.n.seller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spirv-cross: change shared build targets
Date: Sun, 23 Nov 2025 19:05:52 +0000
Message-ID: <464351.patch.6dbe56499db3@nixpkgs.nixlore.dev>
In-Reply-To: <464351@nixpkgs.nixlore.dev>
References: <464351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464351/commits/6dbe56499db33c9d06713f22d3a8a1ae6f4bad76
X-GitHub-Login: Nyxonios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build shared targets for macOS as well. The reason for this is that, for
example, the `sdl3-shadercross` library depends on these shared
libraries to be available. Without this change `sdl3-shadercross` can
not support darwin targets.
---
 pkgs/by-name/sp/spirv-cross/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spirv-cross/package.nix b/pkgs/by-name/sp/spirv-cross/package.nix
index ecc7dd1219fe..9fde81732aaa 100644
--- a/pkgs/by-name/sp/spirv-cross/package.nix
+++ b/pkgs/by-name/sp/spirv-cross/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isUnix [
     (lib.cmakeBool "SPIRV_CROSS_SHARED" true)
   ];
 
