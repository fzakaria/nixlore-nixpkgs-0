From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altair: use finalAttrs
Date: Tue, 27 Oct 2026 17:33:53 +0000
Message-ID: <579726.patch.9e0f75c8a247@nixpkgs.nixlore.dev>
In-Reply-To: <579726@nixpkgs.nixlore.dev>
References: <579726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579726/commits/9e0f75c8a247c1b94f9d8350d68371f7cbfc43bb
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/al/altair/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index 3f19fc4f7e37..874d8b8d5b57 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -5,30 +5,25 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "altair";
   version = "8.5.11";
 
   src = fetchurl {
-    url = "https://github.com/altair-graphql/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
+    url = "https://github.com/altair-graphql/altair/releases/download/v${finalAttrs.version}/altair_${finalAttrs.version}_x86_64_linux.AppImage";
     sha256 = "sha256-WRAlsrDcw/xNwbFvEVvR/ErZa4aynfj8dBRMEVNrI78=";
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
