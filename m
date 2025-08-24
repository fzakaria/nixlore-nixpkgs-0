From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tutanota-desktop: add electron ozone flags
Date: Sun, 24 Aug 2025 18:37:22 +0000
Message-ID: <436544.patch.9d7901340ab1@nixpkgs.nixlore.dev>
In-Reply-To: <436544@nixpkgs.nixlore.dev>
References: <436544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436544/commits/9d7901340ab14d3ea6db761a11728c88e3af6446
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 181ba5f166189864b3a53a82a60b3c2d2d4dc899)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index ff1c49ea1031..2ffea6e5a7e7 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -2,6 +2,7 @@
   lib,
   appimageTools,
   fetchurl,
+  makeWrapper,
   gitUpdater,
 }:
 
@@ -16,6 +17,8 @@ appimageTools.wrapType2 rec {
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
   extraInstallCommands =
     let
       appimageContents = appimageTools.extract { inherit pname version src; };
@@ -26,6 +29,9 @@ appimageTools.wrapType2 rec {
 
       substituteInPlace $out/share/applications/tutanota-desktop.desktop \
         --replace 'Exec=AppRun' 'Exec=${pname}'
+
+      wrapProgram $out/bin/tutanota-desktop \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
     '';
 
   passthru.updateScript = gitUpdater {
