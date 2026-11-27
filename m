From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labymod-launcher: 3.0.14 -> 3.2.2
Date: Fri, 27 Nov 2026 04:15:53 +0000
Message-ID: <593961.patch.28966733ba7c@nixpkgs.nixlore.dev>
In-Reply-To: <593961@nixpkgs.nixlore.dev>
References: <593961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593961/commits/28966733ba7cffbc2b1fd7e0966967cda9e92269
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/la/labymod-launcher/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index c682d0b4cb3a..975d031b8777 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -6,18 +6,18 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "labymod-launcher";
-  version = "3.0.14";
+  version = "3.2.2";
   src = fetchurl {
     name = "labymod-launcher";
-    url = "https://releases.r2.labymod.net/launcher/linux/x64/LabyMod%20Launcher-${finalAttrs.version}.AppImage";
-    hash = "sha256-+NEO4Z8/g54o11YtCFzvNTWHcOTDZyBAQvEcpNg9/Nw=";
+    url = "https://releases.r2.labymod.net/launcher/stable/linux/x64/LabyMod%20Launcher-${finalAttrs.version}-x86_64.AppImage";
+    hash = "sha256-bwr6dNovZnsNpp4uZ15ofuxmvmUwo0LcBqV0ZFvamGI=";
   };
 
   extraInstallCommands = ''
     install -Dm444 ${finalAttrs.contents}/labymodlauncher.desktop $out/share/applications/labymod-launcher.desktop
     install -Dm444 ${finalAttrs.contents}/resources/icons/icon.png $out/share/icons/hicolor/512x512/apps/labymod-launcher.png
     substituteInPlace $out/share/applications/labymod-launcher.desktop \
-      --replace-fail 'Exec=labymodlauncher' 'Exec=labymod-launcher' \
+      --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=labymod-launcher' \
       --replace-fail 'Icon=labymodlauncher' 'Icon=labymod-launcher'
   '';
 
