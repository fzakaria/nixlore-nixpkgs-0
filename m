From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dislocker: fix build on Darwin
Date: Tue, 27 Oct 2026 02:26:03 +0000
Message-ID: <579490.patch.a794d6dbab44@nixpkgs.nixlore.dev>
In-Reply-To: <579490@nixpkgs.nixlore.dev>
References: <579490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579490/commits/a794d6dbab44a0366601c9c7f83006b1f9fdd6c7
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now uses the extended macFUSE function signatures on macOS [1],
so stop setting `FUSE_DARWIN_ENABLE_EXTENSIONS`.

[1]: https://github.com/Aorimn/dislocker/commit/aafbdfb549b2f977fab799e4d3bdfc4be31dc1c7

(cherry picked from commit f28f0780fc71f8c0444c8e0ab53c3617d9ee3bfa)
---
 pkgs/by-name/di/dislocker/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index f0e43fef4983..4f4fa87db2a9 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -30,8 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     mbedtls
   ];
 
-  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-DFUSE_DARWIN_ENABLE_EXTENSIONS=0";
-
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
   };
@@ -45,6 +43,5 @@ stdenv.mkDerivation (finalAttrs: {
       yuannan
     ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
