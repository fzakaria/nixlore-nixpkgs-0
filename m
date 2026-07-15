From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjadeo: fix build on darwin
Date: Wed, 15 Jul 2026 01:54:41 +0000
Message-ID: <542031.patch.f5d9c189e7d5@nixpkgs.nixlore.dev>
In-Reply-To: <542031@nixpkgs.nixlore.dev>
References: <542031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542031/commits/f5d9c189e7d515e323b2f76363d02cd4ffe37373
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xj/xjadeo/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xj/xjadeo/package.nix b/pkgs/by-name/xj/xjadeo/package.nix
index ab7ae228ad7e..da78344f118d 100644
--- a/pkgs/by-name/xj/xjadeo/package.nix
+++ b/pkgs/by-name/xj/xjadeo/package.nix
@@ -10,6 +10,7 @@
   liblo,
   libx11,
   libxv,
+  llvmPackages,
   pkg-config,
   portmidi,
   libxpm,
@@ -30,7 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-  ];
+  ]
+  # TODO: Remove once #536365 reaches this branch
+  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.lld;
 
   buildInputs = [
     ffmpeg
@@ -52,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     libxv
   ];
 
+  # TODO: Remove once #536365 reaches this branch
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
+
   meta = {
     description = "X Jack Video Monitor";
     longDescription = ''
