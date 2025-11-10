From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alacritty-theme: remove unnecessary attrs
Date: Mon, 10 Nov 2025 20:19:39 +0000
Message-ID: <460462.patch.a37f87da30f6@nixpkgs.nixlore.dev>
In-Reply-To: <460462@nixpkgs.nixlore.dev>
References: <460462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460462/commits/a37f87da30f66267b645ef7357626400859cd5ed
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `dont*` are of no use: the source doesn't have Makefile or configure
- `sourceRoot` is also unneeded: we can just install themes from
  `/themes`
---
 pkgs/by-name/al/alacritty-theme/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index 09435f3d4689..fead8a940baa 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -5,7 +5,7 @@
   stdenvNoCC,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "alacritty-theme";
   version = "0-unstable-2026-02-13";
 
@@ -17,14 +17,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sparseCheckout = [ "themes" ];
   };
 
-  dontConfigure = true;
-  dontBuild = true;
   preferLocalBuild = true;
 
-  sourceRoot = "${finalAttrs.src.name}/themes";
   installPhase = ''
     runHook preInstall
-    install -Dt $out/share/alacritty-theme *.toml
+    install -Dt $out/share/alacritty-theme themes/*.toml
     runHook postInstall
   '';
 
@@ -39,4 +36,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.nicoo ];
     platforms = lib.platforms.all;
   };
-})
+}
