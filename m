From: "Christian Lask" <christian.lask@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphone-desktop: Fix missing ringtones
Date: Wed, 22 Jul 2026 10:11:36 +0000
Message-ID: <544500.patch.4c78f6f1311a@nixpkgs.nixlore.dev>
In-Reply-To: <544500@nixpkgs.nixlore.dev>
References: <544500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544500/commits/4c78f6f1311a9acd2002dacef4b542591fdc86f2
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linphone installed from nixpkgs was not able to play the ringtone
for an incoming call.

The reason for this was the ringtone audio files are part of the
`linphonePackages.liblinphone` package itself, but belong to
`linphonePackages.liblinphone`.

However, they were were not linked to where the
`linphonePackages.linphone-desktop` package expected them to be.

This commit fixes that.
---
 .../instant-messengers/linphone/linphone-desktop/default.nix  | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
index 387c76c06f04..5f3d4de66b5a 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
@@ -139,7 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preInstall = ''
     mkdir -p $out/share/linphone
-    mkdir -p $out/share/sounds/linphone
     mkdir -p $out/share/belr
   '';
 
@@ -156,6 +155,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${mediastreamer2}/lib/mediastreamer/plugins/* $out/lib/mediastreamer/plugins/
     ln -s ${grammars} $out/share/belr/grammars
 
+    mkdir -p $out/share/sounds/linphone/
+    ln -s ${liblinphone}/share/sounds/linphone/rings $out/share/sounds/linphone/rings
+
     wrapProgram $out/bin/linphone \
       --unset QML2_IMPORT_PATH \
       --set MEDIASTREAMER_PLUGINS_DIR $out/lib/mediastreamer/plugins
