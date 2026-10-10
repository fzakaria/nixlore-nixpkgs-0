From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jan: 0.8.4 -> 0.8.6
Date: Sat, 10 Oct 2026 08:57:22 +0000
Message-ID: <572424.patch.2b824d6e6454@nixpkgs.nixlore.dev>
In-Reply-To: <572424@nixpkgs.nixlore.dev>
References: <572424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572424/commits/2b824d6e645457aeb76ec9dbf88fb8b7696d26f0
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ja/jan/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index ed7871c99459..dc09678dba00 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -11,16 +11,16 @@
 }:
 
 let
-  version = "0.8.4";
+  version = "0.8.6";
 
   darwin-src = fetchzip {
     url = "https://github.com/janhq/jan/releases/download/v${version}/jan-mac-universal-${version}.zip";
-    hash = "sha256-hK9cu9c2kJRCJ3iy0CucRP0whgDgF5K29JgR4AIKXVg=";
+    hash = "sha256-jQIY69PT+jMh3bUd2tgscKzvT/TBy8TqF6pFrsl7XAg=";
   };
 
   linux-src = fetchurl {
     url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
-    hash = "sha256-NNTIq02kisIjINS2TCh0Rb2UyRMSlJLR2+uzZmWxSVo=";
+    hash = "sha256-L+cPsIhHOnvbSZ5c4HHVpXPFR1VpFIJduYnsHdEFIGY=";
   };
 
   appimageContents = appimageTools.extract {
@@ -37,7 +37,7 @@ let
     homepage = "https://github.com/janhq/jan";
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    mainProgram = "Jan";
+    mainProgram = "Jan-Desktop";
     maintainers = with lib.maintainers; [ dfjay ];
     platforms =
       lib.platforms.darwin
@@ -49,6 +49,8 @@ let
     inherit version;
     src = linux-src;
 
+    executableName = "Jan-Desktop";
+
     extraInstallCommands = ''
       install -Dm444 ${appimageContents}/Jan.desktop -t $out/share/applications
       cp -r ${appimageContents}/usr/share/icons $out/share
@@ -80,9 +82,7 @@ let
       mkdir -p $out/Applications/Jan.app
       mkdir -p $out/bin
       cp -R $src/. $out/Applications/Jan.app/
-      if [ -x "$out/Applications/Jan.app/Contents/MacOS/Jan" ]; then
-        makeWrapper "$out/Applications/Jan.app/Contents/MacOS/Jan" $out/bin/Jan
-      fi
+      makeWrapper "$out/Applications/Jan.app/Contents/MacOS/Jan-Desktop" $out/bin/Jan-Desktop
 
       runHook postInstall
     '';
