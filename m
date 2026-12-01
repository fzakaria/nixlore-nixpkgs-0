From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/87] tailscale-gui: 1.98.5 -> 1.104.7
Date: Tue, 01 Dec 2026 15:28:27 +0000
Message-ID: <596149.patch.d5a5c303c1a8@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/d5a5c303c1a8ed6f0e5b6fd41737816522da84c8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ta/tailscale-gui/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale-gui/package.nix b/pkgs/by-name/ta/tailscale-gui/package.nix
index 2bdeb434acbc..45d4b60e28cc 100644
--- a/pkgs/by-name/ta/tailscale-gui/package.nix
+++ b/pkgs/by-name/ta/tailscale-gui/package.nix
@@ -5,6 +5,7 @@
   xar,
   cpio,
   pbzx,
+  makeWrapper,
   writeShellApplication,
   cacert,
   curl,
@@ -14,11 +15,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tailscale-gui";
-  version = "1.98.5";
+  version = "1.104.7";
 
   src = fetchurl {
     url = "https://pkgs.tailscale.com/stable/Tailscale-${finalAttrs.version}-macos.pkg";
-    hash = "sha256-r7e8aKNWaX1psI0a3sohTUv8xmUv8oebH/ndjeHLoVA=";
+    hash = "sha256-Dsq2DgmNMfnL0zSGdHQpPcCJeBVGZdp1w/P+H4IV1uc=";
   };
 
   dontUnpack = true;
@@ -27,6 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     xar
     cpio
     pbzx
+    makeWrapper
   ];
 
   installPhase = ''
@@ -35,11 +37,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cd Distribution.pkg
     pbzx -n Payload | cpio -i
 
-    mkdir -p $out/Applications/Tailscale.app
-    mkdir -p $out/bin
+    mkdir -p $out/Applications
 
-    cp -R Contents $out/Applications/Tailscale.app/
-    ln -s "$out/Applications/Tailscale.app/Contents/MacOS/Tailscale" "$out/bin/tailscale"
+    cp -R Tailscale.app $out/Applications/
+    makeWrapper "$out/Applications/Tailscale.app/Contents/MacOS/Tailscale" "$out/bin/tailscale"
 
     runHook postInstall
   '';
