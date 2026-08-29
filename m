From: "Kaan" <167336594+kaanreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] henkan: 1.6.1 -> 1.9.0
Date: Sat, 29 Aug 2026 20:44:42 +0000
Message-ID: <557821.patch.ce081c0abe9f@nixpkgs.nixlore.dev>
In-Reply-To: <557821@nixpkgs.nixlore.dev>
References: <557821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557821/commits/ce081c0abe9fe3b0c04930bf007e794732cc63a7
X-GitHub-Login: kaanreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the current x86_64 AppImage and include FFmpeg for tempo conversion.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/he/henkan/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/henkan/package.nix b/pkgs/by-name/he/henkan/package.nix
index 5839ff313a10..5096cd4995ba 100644
--- a/pkgs/by-name/he/henkan/package.nix
+++ b/pkgs/by-name/he/henkan/package.nix
@@ -6,16 +6,17 @@
 
 let
   pname = "henkan";
-  version = "1.6.1";
+  version = "1.9.0";
   src = fetchurl {
     url = "https://github.com/kaanreal/henkan/releases/download/v${version}/Henkan-v${version}-linux.AppImage";
-    hash = "sha256-T3zOuSM8daRFW3I/kVIDRuGHo02AP+Fn9axWrNi54cQ=";
+    hash = "sha256-CHLGh4lfhfSVFVepIcuj8b8nEwQdpPKbzoOWb3FJK1M=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  extraPkgs = pkgs: [ pkgs.ffmpeg-headless ];
   extraInstallCommands = ''
     install -Dm644 ${appimageContents}/usr/share/applications/Henkan.desktop \
       $out/share/applications/henkan.desktop
@@ -30,7 +31,7 @@ appimageTools.wrapType2 {
 
   meta = {
     description = "osu!mania to Etterna and StepMania converter";
-    homepage = "https://henkan.kaanreal.me/";
+    homepage = "https://henkan.kaan.moe/";
     downloadPage = "https://github.com/kaanreal/henkan/releases";
     license = lib.licenses.mit;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
