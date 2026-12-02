From: "Krishna Khong" <krishnakhong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fluxer-bin: add Wayland flag support
Date: Wed, 02 Dec 2026 12:07:18 +0000
Message-ID: <596577.patch.acd91dceb15b@nixpkgs.nixlore.dev>
In-Reply-To: <596577@nixpkgs.nixlore.dev>
References: <596577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596577/commits/acd91dceb15b0f2614d64c354b826889c9251af9
X-GitHub-Login: cashewna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap fluxer-bin with the standard NIXOS_OZONE_WL / WAYLAND_DISPLAY Ozone flags, PipeWire screen-capture support, and Wayland IME.
---
 pkgs/by-name/fl/fluxer-bin/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
index 793a1ada5b02..11d05d59d012 100644
--- a/pkgs/by-name/fl/fluxer-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   appimageTools,
   imagemagick,
+  makeWrapper,
 }:
 
 let
@@ -38,7 +39,10 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
 
-  nativeBuildInputs = [ imagemagick ];
+  nativeBuildInputs = [
+    imagemagick
+    makeWrapper
+  ];
 
   extraPkgs =
     pkgs: with pkgs; [
@@ -55,6 +59,9 @@ appimageTools.wrapType2 {
   '';
 
   extraInstallCommands = ''
+    wrapProgram $out/bin/${pname} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
+
     install -Dm444 ${appimageContents}/${desktopName}.desktop -t $out/share/applications
 
     substituteInPlace $out/share/applications/${desktopName}.desktop \
