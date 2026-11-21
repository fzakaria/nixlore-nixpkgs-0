From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundcraft: fix darwin build
Date: Sat, 21 Nov 2026 14:03:36 +0000
Message-ID: <591333.patch.b0a6536a3d42@nixpkgs.nixlore.dev>
In-Reply-To: <591333@nixpkgs.nixlore.dev>
References: <591333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591333/commits/b0a6536a3d42dd787cdd3a6e5b2e2d3791f15989
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make buildInputs and postFixup platform platform dependent
---
 pkgs/by-name/so/soundcraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
index bd06db3ab4b6..e4509cdf1648 100644
--- a/pkgs/by-name/so/soundcraft/package.nix
+++ b/pkgs/by-name/so/soundcraft/package.nix
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libx11
     libxcb
@@ -85,7 +85,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -r assets/app-icon/hicolor $out/share/icons
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --set-rpath "${
       lib.makeLibraryPath [
         alsa-lib
