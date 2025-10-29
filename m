From: "axolord" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mathpix-snipping-tool: fix startup on wayland, add maintainer
Date: Wed, 29 Oct 2025 15:55:59 +0000
Message-ID: <456760.patch.65ab58ecfd3e@nixpkgs.nixlore.dev>
In-Reply-To: <456760@nixpkgs.nixlore.dev>
References: <456760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456760/commits/65ab58ecfd3e05373ccfe0615e406a9349c78b34
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application does not support Wayland and fails to start, attempting
to load an incompatible platform plugin.

This change forces the application to use the XWayland compatibility
layer by explicitly setting QT_QPA_PLATFORM=xcb via makeWrapper.

fixes #414692
---
 pkgs/by-name/ma/mathpix-snipping-tool/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mathpix-snipping-tool/package.nix b/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
index 5f7f5d21dc10..140a97620026 100644
--- a/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
+++ b/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
@@ -2,6 +2,7 @@
   appimageTools,
   lib,
   fetchurl,
+  makeWrapper,
 }:
 let
   pname = "mathpix-snipping-tool";
@@ -17,17 +18,24 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  nativeBuildInputs = [ makeWrapper ];
+
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
 
     cp -r ${appimageContents}/usr/share/icons $out/share
+
+    wrapProgram $out/bin/${pname} --set QT_QPA_PLATFORM xcb
   '';
 
   meta = with lib; {
     description = "OCR tool to convert pictures to LaTeX";
     homepage = "https://mathpix.com/";
     license = licenses.unfree;
-    maintainers = [ maintainers.hiro98 ];
+    maintainers = [
+      maintainers.hiro98
+      maintainers.axodentally
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "mathpix-snipping-tool";
   };
