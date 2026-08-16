From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] altair: use finalAttrs pattern in appimageTools.wrapType2
Date: Sun, 16 Aug 2026 16:56:04 +0000
Message-ID: <553377.patch.6026ee5ea948@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/6026ee5ea94836beb35e23ec8431b287ce2171c0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altair/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index a0b470ce9ea8..22eec407fed4 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -5,30 +5,25 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "altair";
   version = "8.5.3";
 
   src = fetchurl {
-    url = "https://github.com/altair-graphql/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
+    url = "https://github.com/altair-graphql/altair/releases/download/v${finalAttrs.version}/altair_${finalAttrs.version}_x86_64_linux.AppImage";
     sha256 = "sha256-XPw4NCtkInCes471as0Vtvr/SMRaJS6MNBGg0oo/Dro=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit src pname version;
-
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
     wrapProgram $out/bin/altair \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-    install -m 444 -D ${appimageContents}/altair.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/altair.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/altair.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=altair'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   meta = {
@@ -39,4 +34,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ evalexpr ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
