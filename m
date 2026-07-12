From: "ekisu" <dts.ramon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vita3k: 3821 -> 4064
Date: Sun, 12 Jul 2026 21:10:06 +0000
Message-ID: <541201.patch.7eb2be8e9068@nixpkgs.nixlore.dev>
In-Reply-To: <541201@nixpkgs.nixlore.dev>
References: <541201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541201/commits/7eb2be8e9068701b7265bdfc296b522cdf9eee4e
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also unsets `QT_PLUGIN_PATH` and `QML2_IMPORT_PATH` to avoid
crashes on startup; since now Vita3k uses Qt 6.

Assisted-by: OpenCode (MiniMax-M3)
---
 pkgs/by-name/vi/vita3k/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 3be34a8c632e..4d2ff7e43d41 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "vita3k";
-  version = "3821";
+  version = "4064";
 
   src = fetchurl {
     url = "https://github.com/Vita3K/Vita3K-builds/releases/download/${version}/Vita3K-x86_64.AppImage";
-    sha256 = "sha256-U2sGt8zHGODes2DB7qK5xJVAhkxyQ6ku/UCmd1D1184=";
+    sha256 = "sha256-QUzu+7BqiJ8gWWugwyMyKyQ3bXzmAx/zSxJ2+AeVQB4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -28,7 +28,9 @@ appimageTools.wrapType2 rec {
         --replace-fail "Exec=Vita3K" "Exec=vita3k"
       cp -r ${appimageContents}/usr/share/icons $out/share
       wrapProgram $out/bin/vita3k \
-        --set APPIMAGE 1
+        --set APPIMAGE 1 \
+        --unset QT_PLUGIN_PATH \
+        --unset QML2_IMPORT_PATH
     '';
 
   passthru.updateScript = nix-update-script { };
