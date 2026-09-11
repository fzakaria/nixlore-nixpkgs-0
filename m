From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linphonePackages.linphone-desktop: remove double wrapping
Date: Fri, 11 Sep 2026 14:48:56 +0000
Message-ID: <562317.patch.a0d012cf47b8@nixpkgs.nixlore.dev>
In-Reply-To: <562317@nixpkgs.nixlore.dev>
References: <562317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562317/commits/a0d012cf47b8bab515a3c848b1350f656a610557
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eebba02d635926d244132258a96f001ed5a680de)
---
 .../linphone/linphone-desktop/default.nix         | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
index 3099c238c81c..7be34ac3b0b4 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
@@ -146,12 +146,17 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # In order to find mediastreamer plugins, mediastreamer package was patched to
-  # support an environment variable pointing to the plugin directory. Set that
-  # environment variable by wrapping the Linphone executable.
-  #
+  # support an environment variable pointing to the plugin directory.
   # It is quite likely that there are some other files still missing and
   # Linphone will randomly crash when it tries to access those files. Then,
   # those just need to be linked manually below.
+  preFixup = ''
+    qtWrapperArgs+=(
+      --unset QML2_IMPORT_PATH \
+      --set MEDIASTREAMER_PLUGINS_DIR $out/lib/mediastreamer/plugins
+    )
+  '';
+
   postInstall = ''
     mkdir -p $out/lib/mediastreamer/plugins
     ln -s ${msopenh264}/lib/mediastreamer/plugins/* $out/lib/mediastreamer/plugins/
@@ -166,10 +171,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/share/sounds/linphone/
     ln -s ${liblinphone}/share/sounds/linphone/rings $out/share/sounds/linphone/rings
-
-    wrapProgram $out/bin/linphone \
-      --unset QML2_IMPORT_PATH \
-      --set MEDIASTREAMER_PLUGINS_DIR $out/lib/mediastreamer/plugins
   '';
 
   meta = {
