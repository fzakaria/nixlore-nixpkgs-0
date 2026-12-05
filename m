From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] obs-studio-plugins: support aarch64-darwin
Date: Sat, 05 Dec 2026 16:07:11 +0000
Message-ID: <597992.patch.117b6cda4fa0@nixpkgs.nixlore.dev>
In-Reply-To: <597992@nixpkgs.nixlore.dev>
References: <597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597992/commits/117b6cda4fa08fb7fc3f13d823d3680db54af06b
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../video/obs-studio/plugins/obs-3d-effect.nix  |  2 +-
 .../obs-studio/plugins/obs-advanced-masks.nix   |  2 +-
 .../plugins/obs-aitum-multistream/package.nix   |  2 +-
 .../plugins/obs-backgroundremoval/package.nix   | 17 ++++++++++++++++-
 .../obs-studio/plugins/obs-bilibili-stream.nix  |  2 +-
 .../plugins/obs-browser-transition.nix          |  8 ++++++--
 .../obs-studio/plugins/obs-color-monitor.nix    |  2 +-
 .../obs-studio/plugins/obs-composite-blur.nix   |  2 +-
 .../obs-studio/plugins/obs-dir-watch-media.nix  |  7 ++++++-
 .../obs-studio/plugins/obs-dvd-screensaver.nix  |  2 +-
 .../obs-studio/plugins/obs-freeze-filter.nix    |  4 ++--
 .../obs-studio/plugins/obs-gradient-source.nix  |  2 +-
 .../obs-studio/plugins/obs-hyperion/package.nix |  2 +-
 .../video/obs-studio/plugins/obs-markdown.nix   |  2 +-
 .../plugins/obs-media-controls/package.nix      |  2 +-
 .../obs-studio/plugins/obs-move-transition.nix  |  2 +-
 .../plugins/obs-multi-rtmp/package.nix          |  4 ++--
 .../obs-studio/plugins/obs-mute-filter.nix      |  2 +-
 .../video/obs-studio/plugins/obs-noise.nix      |  2 +-
 .../obs-studio/plugins/obs-plugin-countdown.nix |  2 +-
 .../obs-studio/plugins/obs-recursion-effect.nix |  7 ++++++-
 .../obs-studio/plugins/obs-replay-source.nix    |  2 +-
 .../obs-studio/plugins/obs-retro-effects.nix    |  2 +-
 .../video/obs-studio/plugins/obs-rgb-levels.nix |  2 +-
 .../obs-studio/plugins/obs-scale-to-sound.nix   |  2 +-
 .../plugins/obs-scene-as-transition.nix         |  7 ++++++-
 .../obs-studio/plugins/obs-shaderfilter.nix     |  9 ++++++---
 .../obs-studio/plugins/obs-source-clone.nix     |  2 +-
 .../obs-studio/plugins/obs-source-record.nix    |  2 +-
 .../obs-studio/plugins/obs-source-switcher.nix  |  2 +-
 .../plugins/obs-stroke-glow-shadow.nix          |  2 +-
 .../obs-studio/plugins/obs-transition-table.nix |  2 +-
 .../plugins/obs-vertical-canvas/package.nix     |  2 +-
 .../obs-studio/plugins/obs-vintage-filter.nix   |  9 +++++++--
 .../video/obs-studio/plugins/pixel-art.nix      |  2 +-
 35 files changed, 83 insertions(+), 41 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
index 0df94b9432d6..c089bf67db89 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-3d-effect";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
index 15dc5983726f..bab03c271a4f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ rytswd ];
     mainProgram = "obs-advanced-masks";
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
index a900f307f407..06308dc42e42 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Aitum/obs-aitum-multistream";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
index 6bd630a4f154..df112b971e83 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
@@ -44,8 +44,23 @@ stdenv.mkDerivation rec {
     "-DUSE_SYSTEM_OPENCV=ON"
     "-DENABLE_FRONTEND_API=OFF"
     "-DENABLE_QT=OFF"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # clang-scan-deps does not find libc++'s headers.
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
   ];
 
+  # On macOS, the plugin installs itself as in a home directory.
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/lib/obs-plugins
+        mv "$out/Library/Application Support/obs-studio/plugins/obs-backgroundremoval.plugin" $out/lib/obs-plugins/
+        rm -r $out/Library
+      ''
+    else
+      null;
+
   meta = {
     description = "OBS plugin to replace the background in portrait images and video";
     homepage = "https://github.com/occ-ai/obs-backgroundremoval";
@@ -54,6 +69,6 @@ stdenv.mkDerivation rec {
       zahrun
     ];
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
index 97dda2392c3e..ca53e2fd961b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Zarosmm/obs-bilibili-stream";
     changelog = "https://github.com/Zarosmm/obs-bilibili-stream/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
     maintainers = with lib.maintainers; [ kitsunori ];
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
index 93f2c245a703..ee425c0ec66d 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
@@ -22,7 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ obs-studio ];
 
   # obs_source_set_monitoring_type is deprecated since OBS 33
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = toString (
+    [ "-Wno-error=deprecated-declarations" ]
+    # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+    ++ lib.optional stdenv.cc.isClang "-Wno-error=unused-command-line-argument"
+  );
 
   postInstall = ''
     rm -rf $out/obs-plugins $out/data
@@ -35,6 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/exeldro/obs-browser-transition";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
index d7463a0b2d09..66427ae4f3d4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Color Monitor plugin for OBS Studio";
     homepage = "https://github.com/norihiro/obs-color-monitor";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
     maintainers = with lib.maintainers; [ hlad ];
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
index 7811feaba857..9f350a2aa88f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/FiniteSingularity/obs-composite-blur/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
index 5aff2e643546..7f6301156491 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
   postInstall = ''
     rm -rf $out/obs-plugins $out/data
   '';
@@ -29,6 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-dir-watch-media";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
index 4de96ba35b7c..46043d5681fa 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/wimpysworld/obs-dvd-screensaver";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
index 1986b9154af3..fde0ae0905f5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     rm -rf "$out/share"
     mkdir -p "$out/share/obs"
     mv "$out/data/obs-plugins" "$out/share/obs"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Plugin for OBS Studio to freeze a source using a filter";
     homepage = "https://github.com/exeldro/obs-freeze-filter";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
     maintainers = with lib.maintainers; [ pschmitt ];
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
index a02b2f40cd9f..2f744750d4a7 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-gradient-source";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
index bbcfe4bff125..dc2d174b1865 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/hyperion-project/hyperion-obs-plugin";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ algram ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
index c201ff7bec83..d15ff976f8ff 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-markdown";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
index e36ace4ae2c8..f2474d727794 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/exeldro/obs-media-controls";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
index 1cb625ee044f..41e682744f26 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/exeldro/obs-move-transition";
     maintainers = with lib.maintainers; [ starcraft66 ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
index a9bda6df0508..c47c906595cf 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   # install dirs changed after 0.5.0.3-OBS30
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/{lib,share/obs/obs-plugins/}
     mv $out/dist/obs-multi-rtmp/data $out/share/obs/obs-plugins/obs-multi-rtmp
     mv $out/dist/obs-multi-rtmp/bin/64bit $out/lib/obs-plugins
@@ -56,6 +56,6 @@ stdenv.mkDerivation rec {
     description = "Multi-site simultaneous broadcast plugin for OBS Studio";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ jk ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
index 432d9454071e..f51b5f68eb9c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/norihiro/obs-mute-filter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix b/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
index e5911cfe53a3..ff8858cc946c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/FiniteSingularity/obs-noise";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
index aed0df4a42d3..76272849419a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ashmanix/obs-plugin-countdown/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix b/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix
index 3fd0e9a43226..1b2a869abc46 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
   postInstall = ''
     rm -rf $out/obs-plugins $out/data
   '';
@@ -38,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/exeldro/obs-recursion-effect";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
index 67e7c18c7d4a..e4d8732de8f8 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
     description = "Replay source for OBS studio";
     homepage = "https://github.com/exeldro/obs-replay-source";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
     maintainers = with lib.maintainers; [
       flexiondotorg
       pschmitt
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
index fcb53e35b52d..9c2f57fe72a5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/FiniteSingularity/obs-retro-effects";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
index 27569195ea2e..10586836face 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/wimpysworld/obs-rgb-levels";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
index 4ef7be025922..945e740063f6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dimtpap/obs-scale-to-sound";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
index 02cdbd70125c..1bb903e63900 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
   postInstall = ''
     rm -rf $out/obs-plugins $out/data
   '';
@@ -29,6 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/andilippi/obs-scene-as-transition";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
index 21d33332c476..0527e8753e02 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
@@ -24,7 +24,10 @@ stdenv.mkDerivation rec {
     qt6.qtbase
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = toString [
+    (if stdenv.cc.isClang then "-Wno-error=unused-function" else "-Wno-error=discarded-qualifiers")
+    "-Wno-error=deprecated-declarations"
+  ];
 
   cmakeFlags = [
     "-DBUILD_OUT_OF_TREE=On"
@@ -32,7 +35,7 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     rm -rf $out/obs-plugins
     mv $out/data $out/share/obs
   '';
@@ -42,6 +45,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-shaderfilter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
index 7386583deb62..071007b599cb 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/exeldro/obs-source-clone";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
index 208cf4334b78..a0beedf39aad 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
       elzorrorebelde
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
index 1046a9435c2c..c9466dc528f4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/exeldro/obs-source-switcher";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
index b2d2499ce4d7..003a4755f22e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
index c96f2e4d24df..a9ae4b82e971 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/exeldro/obs-transition-table";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
index 2cfa6b08cce2..c98baca53447 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
       jonhermansen
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
index 36df38fa5ea0..d21556de99de 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
@@ -20,7 +20,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postInstall = ''
+  # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir $out/lib $out/share
     mv $out/obs-plugins/64bit $out/lib/obs-plugins
     rm -rf $out/obs-plugins
@@ -32,6 +37,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/cg2121/obs-vintage-filter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/pixel-art.nix b/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
index cf937b23b9f5..abdc52829bdb 100644
--- a/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
+++ b/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dspstanky/pixel-art";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
