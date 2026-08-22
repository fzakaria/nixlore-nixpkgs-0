From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] vellum: 0.6.0 -> 0.7.0
Date: Sat, 22 Aug 2026 15:30:58 +0000
Message-ID: <555427.patch.e92eb9dccebd@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/e92eb9dccebdb3f7fca7d1c9645d09b6ad463758
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/greyxp1/vellum/releases/tag/v0.7.0
---
 pkgs/by-name/ve/vellum/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
index de66b9f9b8bf..0b716ab234f7 100644
--- a/pkgs/by-name/ve/vellum/package.nix
+++ b/pkgs/by-name/ve/vellum/package.nix
@@ -2,7 +2,6 @@
   fetchFromGitHub,
   installShellFiles,
   lib,
-  libGL,
   libxkbcommon,
   makeBinaryWrapper,
   pkg-config,
@@ -14,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vellum";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "greyxp1";
     repo = "vellum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uWGaCeENwaqg2+wbtfgpDAjxIsJbgUcMnvSPauwjcBI=";
+    hash = "sha256-tIPQ0uFnklgb39i0bS0Rz1jXJlVF6dz5jxMMxSyH+aA=";
   };
 
-  cargoHash = "sha256-quZW6jkGzvRHNgkJQS4entJyXeYftBOV89hKaFfQCDw=";
+  cargoHash = "sha256-uycCEO07mrucAxbgsePcUjy0qyRSDJQqGftHZ6ujWMg=";
 
   __structuredAttrs = true;
 
@@ -45,7 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/vellum \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
-          libGL
           vulkan-loader
           wayland
         ]
