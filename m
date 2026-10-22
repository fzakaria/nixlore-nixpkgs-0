From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dislocker: fix build on Darwin
Date: Thu, 22 Oct 2026 04:54:59 +0000
Message-ID: <577186.patch.f28f0780fc71@nixpkgs.nixlore.dev>
In-Reply-To: <577186@nixpkgs.nixlore.dev>
References: <577186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577186/commits/f28f0780fc71f8c0444c8e0ab53c3617d9ee3bfa
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now uses the extended macFUSE function signatures on macOS [1],
so stop setting `FUSE_DARWIN_ENABLE_EXTENSIONS`.

[1]: https://github.com/Aorimn/dislocker/commit/aafbdfb549b2f977fab799e4d3bdfc4be31dc1c7
---
 pkgs/by-name/di/dislocker/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 12f5f3e72531..b2e06ca3a448 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -36,8 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true; # runs some sanity checks against crypto library bindings
 
-  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-DFUSE_DARWIN_ENABLE_EXTENSIONS=0";
-
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
   };
@@ -51,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
       yuannan
     ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
