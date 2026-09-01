From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: fix blackmagicraw-player/speedtest Qt ABI mismatch
Date: Tue, 01 Sep 2026 20:16:08 +0000
Message-ID: <558907.patch.05d9a48bd25d@nixpkgs.nixlore.dev>
In-Reply-To: <558907@nixpkgs.nixlore.dev>
References: <558907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558907/commits/05d9a48bd25db7030ef03f5a1841288f52d12754
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BRAW tools (BlackmagicRAWPlayer, BlackmagicRAWSpeedTest) bundle their
own Qt (5.9) under BlackmagicRAWPlayer/lib and .../plugins. The shared
davinci-wrapper forced Resolve's Qt (5.15) via LD_LIBRARY_PATH/QT_PLUGIN_PATH,
which segfaulted these apps in QGraphicsView/QFileDialog.

Add a dedicated wrapper that re-enters the FHS environment but points
LD_LIBRARY_PATH/QT_PLUGIN_PATH at the app's own Qt before exec'ing. The other
wrappers (control panels, fairlight, remote monitor) are unchanged.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 28 ++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index fa369141cf79..d8aadb015ce4 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -372,9 +372,29 @@ buildFHSEnv {
         writeShellScript name ''
           exec "$(dirname "$0")/${execName}" ${bin} "$@"
         '';
-      wrappers = {
+      # The BRAW tools bundle their own Qt (5.9) under BlackmagicRAWPlayer/lib
+      # and .../plugins. The shared davinci-wrapper forces Resolve's Qt (5.15)
+      # via LD_LIBRARY_PATH/QT_PLUGIN_PATH, which segfaults these apps in
+      # QGraphicsView/QFileDialog. Re-enter the FHS env but point those vars at
+      # the app's own Qt before exec'ing.
+      mkBrawWrapper =
+        name: bin:
+        let
+          appDir =
+            if builtins.hasPrefix "BlackmagicRAWPlayer" bin
+            then "${davinci}/BlackmagicRAWPlayer"
+            else "${davinci}/BlackmagicRAWSpeedTest";
+        in
+        writeShellScript name ''
+          export LD_LIBRARY_PATH="${appDir}/lib"
+          export QT_PLUGIN_PATH="${appDir}/plugins"
+          exec "$(dirname "$0")/${execName}" ${bin} "$@"
+        '';
+      brawWrappers = {
         "blackmagicraw-player" = "${davinci}/BlackmagicRAWPlayer/BlackmagicRAWPlayer";
         "blackmagicraw-speedtest" = "${davinci}/BlackmagicRAWSpeedTest/BlackmagicRAWSpeedTest";
+      };
+      wrappers = {
         "davinci-control-panels-setup" =
           ''"${davinci}/DaVinci Control Panels Setup/DaVinci Control Panels Setup"'';
         "davinci-fairlight-studio-utility" =
@@ -405,6 +425,12 @@ buildFHSEnv {
           ln -s ${mkWrapper name bin} $out/bin/${name}
         '') wrappers
       )}
+      # BRAW tools need their own Qt (5.9); install them with the dedicated wrapper
+      ${lib.concatStringsSep "\n" (
+        lib.mapAttrsToList (name: bin: ''
+          ln -s ${mkBrawWrapper name bin} $out/bin/${name}
+        '') brawWrappers
+      )}
 
       # MIME type definitions for .drp, .braw, etc.
       mkdir -p $out/share/mime/packages
