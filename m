From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] snowemu: add darwin support
Date: Wed, 11 Nov 2026 21:32:42 +0000
Message-ID: <586912.patch.1e9c11b57c53@nixpkgs.nixlore.dev>
In-Reply-To: <586912@nixpkgs.nixlore.dev>
References: <586912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586912/commits/1e9c11b57c53f884417554f7cd1f1b5c8114663e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowemu/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
index 8509ba25a5bf..e6910989fa93 100644
--- a/pkgs/by-name/sn/snowemu/package.nix
+++ b/pkgs/by-name/sn/snowemu/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   alsa-lib,
+  desktopToDarwinBundle,
   libGL,
   libgit2,
   libx11,
@@ -31,13 +33,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
-    alsa-lib
     libgit2
     zstd
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
   cargoHash = "sha256-C7rCx0g77R+1f0la+j3pVW0bShGPdJD3btAIYg3yzMw=";
 
@@ -59,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "/usr/share/icons" "$out/share/icons"
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-rpath ${
       lib.makeLibraryPath [
         libGL
@@ -87,7 +92,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/twvd/snow/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nulleric ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "snowemu";
+    mainDarwinApp = "Snow.app";
   };
 })
