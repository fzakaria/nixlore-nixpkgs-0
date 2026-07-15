From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "xjadeo: fix build on darwin"
Date: Wed, 15 Jul 2026 03:21:26 +0000
Message-ID: <542051.patch.bd06a92714d9@nixpkgs.nixlore.dev>
In-Reply-To: <542051@nixpkgs.nixlore.dev>
References: <542051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542051/commits/bd06a92714d975e379b91e2661507707eb902c3d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f5d9c189e7d515e323b2f76363d02cd4ffe37373.
---
 pkgs/by-name/xj/xjadeo/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/xj/xjadeo/package.nix b/pkgs/by-name/xj/xjadeo/package.nix
index da78344f118d..ab7ae228ad7e 100644
--- a/pkgs/by-name/xj/xjadeo/package.nix
+++ b/pkgs/by-name/xj/xjadeo/package.nix
@@ -10,7 +10,6 @@
   liblo,
   libx11,
   libxv,
-  llvmPackages,
   pkg-config,
   portmidi,
   libxpm,
@@ -31,9 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-  ]
-  # TODO: Remove once #536365 reaches this branch
-  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.lld;
+  ];
 
   buildInputs = [
     ffmpeg
@@ -55,11 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxv
   ];
 
-  # TODO: Remove once #536365 reaches this branch
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_CFLAGS_LINK = "-fuse-ld=lld";
-  };
-
   meta = {
     description = "X Jack Video Monitor";
     longDescription = ''
