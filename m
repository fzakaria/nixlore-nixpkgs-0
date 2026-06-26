From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins: migrate to packagesFromDirectoryRecursive
Date: Fri, 26 Jun 2026 17:57:18 +0000
Message-ID: <535755.patch.4a317fa67073@nixpkgs.nixlore.dev>
In-Reply-To: <535755@nixpkgs.nixlore.dev>
References: <535755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535755/commits/4a317fa670737243ac8eb2c8736b12807be9d93e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/obs-studio/plugins.nix |   8 ++
 .../video/obs-studio/plugins/default.nix      | 120 ------------------
 pkgs/top-level/all-packages.nix               |   4 +-
 3 files changed, 11 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/plugins.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins.nix b/pkgs/applications/video/obs-studio/plugins.nix
new file mode 100644
index 000000000000..26ed93e673c3
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins.nix
@@ -0,0 +1,8 @@
+{
+  lib,
+  callPackage,
+}:
+lib.packagesFromDirectoryRecursive {
+  inherit callPackage;
+  directory = ./plugins;
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
deleted file mode 100644
index fed1c01e922e..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  callPackage,
-  qt6Packages,
-  pkgsi686Linux,
-}:
-
-# When adding new plugins:
-# - Respect alphabetical order. On diversion, file a PR.
-# - Plugin name should reflect upstream's name. Including or excluding "obs" prefix/suffix.
-# - Add plugin to it's own directory (because of future patches).
-
-{
-  advanced-scene-switcher = qt6Packages.callPackage ./advanced-scene-switcher { };
-
-  droidcam-obs = callPackage ./droidcam-obs { };
-
-  distroav = qt6Packages.callPackage ./distroav { };
-
-  input-overlay = qt6Packages.callPackage ./input-overlay.nix { };
-
-  looking-glass-obs = callPackage ./looking-glass-obs.nix { };
-
-  obs-3d-effect = callPackage ./obs-3d-effect.nix { };
-
-  obs-advanced-masks = callPackage ./obs-advanced-masks.nix { };
-
-  obs-aitum-multistream = qt6Packages.callPackage ./obs-aitum-multistream.nix { };
-
-  obs-backgroundremoval = callPackage ./obs-backgroundremoval { };
-
-  obs-browser-transition = callPackage ./obs-browser-transition.nix { };
-
-  obs-color-monitor = qt6Packages.callPackage ./obs-color-monitor.nix { };
-
-  obs-command-source = callPackage ./obs-command-source.nix { };
-
-  obs-composite-blur = callPackage ./obs-composite-blur.nix { };
-
-  obs-dir-watch-media = callPackage ./obs-dir-watch-media.nix { };
-
-  obs-dvd-screensaver = callPackage ./obs-dvd-screensaver.nix { };
-
-  obs-freeze-filter = qt6Packages.callPackage ./obs-freeze-filter.nix { };
-
-  obs-gradient-source = callPackage ./obs-gradient-source.nix { };
-
-  obs-gstreamer = callPackage ./obs-gstreamer.nix { };
-
-  obs-hyperion = qt6Packages.callPackage ./obs-hyperion/default.nix { };
-
-  obs-livesplit-one = callPackage ./obs-livesplit-one { };
-
-  obs-markdown = callPackage ./obs-markdown.nix { };
-
-  obs-media-controls = qt6Packages.callPackage ./obs-media-controls { };
-
-  obs-move-transition = callPackage ./obs-move-transition.nix { };
-
-  obs-multi-rtmp = qt6Packages.callPackage ./obs-multi-rtmp { };
-
-  obs-mute-filter = callPackage ./obs-mute-filter.nix { };
-
-  obs-noise = callPackage ./obs-noise.nix { };
-
-  obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix { };
-
-  obs-plugin-countdown = qt6Packages.callPackage ./obs-plugin-countdown.nix { };
-
-  obs-recursion-effect = callPackage ./obs-recursion-effect.nix { };
-
-  obs-replay-source = qt6Packages.callPackage ./obs-replay-source.nix { };
-
-  obs-retro-effects = callPackage ./obs-retro-effects.nix { };
-
-  obs-rgb-levels = callPackage ./obs-rgb-levels.nix { };
-
-  obs-scale-to-sound = callPackage ./obs-scale-to-sound.nix { };
-
-  obs-scene-as-transition = callPackage ./obs-scene-as-transition.nix { };
-
-  obs-shaderfilter = qt6Packages.callPackage ./obs-shaderfilter.nix { };
-
-  obs-source-clone = callPackage ./obs-source-clone.nix { };
-
-  obs-source-record = callPackage ./obs-source-record.nix { };
-
-  obs-source-switcher = callPackage ./obs-source-switcher.nix { };
-
-  obs-stroke-glow-shadow = callPackage ./obs-stroke-glow-shadow.nix { };
-
-  obs-teleport = callPackage ./obs-teleport { };
-
-  obs-text-pthread = callPackage ./obs-text-pthread.nix { };
-
-  obs-transition-table = qt6Packages.callPackage ./obs-transition-table.nix { };
-
-  obs-tuna = qt6Packages.callPackage ./obs-tuna { };
-
-  obs-vaapi = callPackage ./obs-vaapi { };
-
-  obs-vertical-canvas = qt6Packages.callPackage ./obs-vertical-canvas.nix { };
-
-  obs-vintage-filter = callPackage ./obs-vintage-filter.nix { };
-
-  obs-vkcapture = callPackage ./obs-vkcapture.nix {
-    obs-vkcapture32 = pkgsi686Linux.obs-studio-plugins.obs-vkcapture;
-  };
-
-  obs-vnc = callPackage ./obs-vnc.nix { };
-
-  obs-wayland-hotkeys = qt6Packages.callPackage ./obs-wayland-hotkeys { };
-
-  obs-websocket = qt6Packages.callPackage ./obs-websocket.nix { }; # Websocket 4.x compatibility for OBS Studio 28+
-
-  pixel-art = callPackage ./pixel-art.nix { };
-
-  wlrobs = callPackage ./wlrobs.nix { };
-
-  waveform = callPackage ./waveform { };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50f211b6fa85..82a727f7329c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8923,7 +8923,9 @@ with pkgs;
 
   obs-studio = qt6Packages.callPackage ../applications/video/obs-studio { };
 
-  obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins { });
+  obs-studio-plugins = recurseIntoAttrs (
+    callPackage ../applications/video/obs-studio/plugins.nix { }
+  );
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
 
   open-music-kontrollers = recurseIntoAttrs {
