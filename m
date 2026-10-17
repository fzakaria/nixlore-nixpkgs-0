From: =?utf-8?q?Andreas_K=C3=A4llberg?= <andreas.kallberg@webbhuset.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: remove unused libjack2 left over from MuseScore 3
Date: Sat, 17 Oct 2026 18:18:21 +0000
Message-ID: <575349.patch.f366466d35fd@nixpkgs.nixlore.dev>
In-Reply-To: <575349@nixpkgs.nixlore.dev>
References: <575349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575349/commits/f366466d35fdc8854ea0d414315a2ea7d0c64348
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper put libjack2 on LD_LIBRARY_PATH because MuseScore 3 loaded
libjack at runtime (#135740). MuseScore 4 only has a JACK driver with
MUSE_MODULE_AUDIO_JACK, which defaults to OFF and is not set here (nor
by upstream's own Linux builds). When enabled, libjack is linked at
build time (src/framework/audio/driver/CMakeLists.txt), and nothing in
src/ loads it at runtime, so neither the library path nor the build
input is used.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mu/musescore/package.nix | 34 ++++++++++-----------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 68f9c05dae61..0f7f107d3fb0 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -18,7 +18,6 @@
   freetype,
   qt6,
   lame,
-  libjack2,
   libogg,
   libopus,
   libopusenc,
@@ -83,25 +82,19 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "MUE_BUILD_MACOS_INTEGRATION" false)
   ];
 
-  qtWrapperArgs = [
-    # MuseScore JACK backend loads libjack at runtime.
-    "--prefix"
-    "${lib.optionalString stdenv.hostPlatform.isDarwin "DY"}LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [ libjack2 ])
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
-    "--set"
-    "ALSA_PLUGIN_DIR"
-    "${alsa-plugins}/lib/alsa-lib"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    # There are some issues with using the wayland backend, see:
-    # https://musescore.org/en/node/321936
-    "--set-default"
-    "QT_QPA_PLATFORM"
-    "xcb"
-  ];
+  qtWrapperArgs =
+    lib.optionals (stdenv.hostPlatform.isLinux) [
+      "--set"
+      "ALSA_PLUGIN_DIR"
+      "${alsa-plugins}/lib/alsa-lib"
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      # There are some issues with using the wayland backend, see:
+      # https://musescore.org/en/node/321936
+      "--set-default"
+      "QT_QPA_PLATFORM"
+      "xcb"
+    ];
 
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
@@ -132,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtscxml
     qt6.qtsvg
     lame
-    libjack2
     libogg
     libopus
     libopusenc
