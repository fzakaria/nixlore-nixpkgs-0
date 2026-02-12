From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opus-tools: rename from opusTools
Date: Thu, 12 Feb 2026 04:17:59 +0000
Message-ID: <489667.patch.6ba9eca7e17f@nixpkgs.nixlore.dev>
In-Reply-To: <489667@nixpkgs.nixlore.dev>
References: <489667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489667/commits/6ba9eca7e17ff16af65b69382abbfdfd01c4f1fc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 .../networking/mkchromecast/default.nix       |  4 +-
 pkgs/by-name/as/asunder/package.nix           |  4 +-
 pkgs/by-name/ca/caudec/package.nix            |  4 +-
 pkgs/by-name/fl/flac2all/package.nix          |  4 +-
 pkgs/by-name/fl/flacon/package.nix            |  4 +-
 pkgs/by-name/op/opus-tools/package.nix        | 38 +++++++++++++++++++
 pkgs/by-name/op/opusTools/package.nix         | 38 -------------------
 pkgs/by-name/pu/pulseaudio-dlna/package.nix   |  4 +-
 pkgs/kde/gear/audiocd-kio/default.nix         |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 10 files changed, 53 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/op/opus-tools/package.nix
 delete mode 100644 pkgs/by-name/op/opusTools/package.nix

diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
index 4faad8ccaaec..f0db4eec7065 100644
--- a/pkgs/applications/networking/mkchromecast/default.nix
+++ b/pkgs/applications/networking/mkchromecast/default.nix
@@ -12,7 +12,7 @@
   pulseaudio,
   nodejs,
   yt-dlp,
-  opusTools,
+  opus-tools,
   gst_all_1,
   enableSonos ? true,
   qtwayland,
@@ -23,7 +23,7 @@ let
     sox
     flac
     lame
-    opusTools
+    opus-tools
     gst_all_1.gstreamer
     nodejs
     ffmpeg
diff --git a/pkgs/by-name/as/asunder/package.nix b/pkgs/by-name/as/asunder/package.nix
index 190df9934acc..e9ab12962cfb 100644
--- a/pkgs/by-name/as/asunder/package.nix
+++ b/pkgs/by-name/as/asunder/package.nix
@@ -15,7 +15,7 @@
   flacSupport ? true,
   flac,
   opusSupport ? false,
-  opusTools,
+  opus-tools,
   wavpackSupport ? false,
   wavpack,
   #, musepackSupport ? false, TODO: mpcenc
@@ -29,7 +29,7 @@ let
     lib.optional mp3Support lame
     ++ lib.optional oggSupport vorbis-tools
     ++ lib.optional flacSupport flac
-    ++ lib.optional opusSupport opusTools
+    ++ lib.optional opusSupport opus-tools
     ++ lib.optional wavpackSupport wavpack
     ++ lib.optional monkeysAudioSupport monkeys-audio
     ++ [ cdparanoia ];
diff --git a/pkgs/by-name/ca/caudec/package.nix b/pkgs/by-name/ca/caudec/package.nix
index b53a71d7d7ab..06b8c8622a28 100644
--- a/pkgs/by-name/ca/caudec/package.nix
+++ b/pkgs/by-name/ca/caudec/package.nix
@@ -7,7 +7,7 @@
   findutils,
   flac,
   lame,
-  opusTools,
+  opus-tools,
   procps,
   sox,
 }:
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
           findutils
           sox
           procps
-          opusTools
+          opus-tools
           lame
           flac
         ]
diff --git a/pkgs/by-name/fl/flac2all/package.nix b/pkgs/by-name/fl/flac2all/package.nix
index 2ed601e76dd4..ebe3e5b2d236 100644
--- a/pkgs/by-name/fl/flac2all/package.nix
+++ b/pkgs/by-name/fl/flac2all/package.nix
@@ -4,7 +4,7 @@
   lib,
   flac,
   lame,
-  opusTools,
+  opus-tools,
   vorbis-tools,
   ffmpeg,
 }:
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
           flac
           lame
           # Optional deps depending on encoding types
-          opusTools
+          opus-tools
           vorbis-tools
           ffmpeg
         ]
diff --git a/pkgs/by-name/fl/flacon/package.nix b/pkgs/by-name/fl/flacon/package.nix
index 594f25869473..5528bc4b42a5 100644
--- a/pkgs/by-name/fl/flacon/package.nix
+++ b/pkgs/by-name/fl/flacon/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   shntool,
   flac,
-  opusTools,
+  opus-tools,
   vorbis-tools,
   mp3gain,
   lame,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   bin_path = lib.makeBinPath [
     shntool
     flac
-    opusTools
+    opus-tools
     vorbis-tools
     mp3gain
     lame
diff --git a/pkgs/by-name/op/opus-tools/package.nix b/pkgs/by-name/op/opus-tools/package.nix
new file mode 100644
index 000000000000..398b6cf67942
--- /dev/null
+++ b/pkgs/by-name/op/opus-tools/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libogg,
+  libao,
+  pkg-config,
+  flac,
+  opusfile,
+  libopusenc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opus-tools";
+  version = "0.2";
+
+  src = fetchurl {
+    url = "https://downloads.xiph.org/releases/opus/opus-tools-${finalAttrs.version}.tar.gz";
+    sha256 = "11pzl27s4vcz4m18ch72nivbhww2zmzn56wspb7rll1y1nq6rrdl";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libogg
+    libao
+    flac
+    opusfile
+    libopusenc
+  ];
+
+  meta = {
+    description = "Tools to work with opus encoded audio streams";
+    homepage = "https://www.opus-codec.org/";
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/op/opusTools/package.nix b/pkgs/by-name/op/opusTools/package.nix
deleted file mode 100644
index 398b6cf67942..000000000000
--- a/pkgs/by-name/op/opusTools/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libogg,
-  libao,
-  pkg-config,
-  flac,
-  opusfile,
-  libopusenc,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "opus-tools";
-  version = "0.2";
-
-  src = fetchurl {
-    url = "https://downloads.xiph.org/releases/opus/opus-tools-${finalAttrs.version}.tar.gz";
-    sha256 = "11pzl27s4vcz4m18ch72nivbhww2zmzn56wspb7rll1y1nq6rrdl";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libogg
-    libao
-    flac
-    opusfile
-    libopusenc
-  ];
-
-  meta = {
-    description = "Tools to work with opus encoded audio streams";
-    homepage = "https://www.opus-codec.org/";
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/pu/pulseaudio-dlna/package.nix b/pkgs/by-name/pu/pulseaudio-dlna/package.nix
index 2b995bacd9a9..f8fc1118d21b 100644
--- a/pkgs/by-name/pu/pulseaudio-dlna/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-dlna/package.nix
@@ -5,7 +5,7 @@
   mp3Support ? true,
   lame,
   opusSupport ? true,
-  opusTools,
+  opus-tools,
   faacSupport ? false,
   faac,
   flacSupport ? true,
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication {
       zeroconf
     ]
     ++ lib.optional mp3Support lame
-    ++ lib.optional opusSupport opusTools
+    ++ lib.optional opusSupport opus-tools
     ++ lib.optional faacSupport faac
     ++ lib.optional flacSupport flac
     ++ lib.optional soxSupport sox
diff --git a/pkgs/kde/gear/audiocd-kio/default.nix b/pkgs/kde/gear/audiocd-kio/default.nix
index c99990ff606c..f331cac51aa1 100644
--- a/pkgs/kde/gear/audiocd-kio/default.nix
+++ b/pkgs/kde/gear/audiocd-kio/default.nix
@@ -7,7 +7,7 @@
   libvorbis,
   replaceVars,
   lame,
-  opusTools,
+  opus-tools,
 }:
 mkKdeDerivation {
   pname = "audiocd-kio";
@@ -15,7 +15,7 @@ mkKdeDerivation {
   patches = [
     (replaceVars ./encoder-paths.patch {
       lame = lib.getExe lame;
-      opusenc = "${opusTools}/bin/opusenc";
+      opusenc = "${opus-tools}/bin/opusenc";
     })
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..9858f46d133b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1454,6 +1454,7 @@ mapAliases {
   opentofu-ls = warnAlias "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
   opentracing-cpp = throw "'opentracingc-cpp' has been removed as it was archived upstream in 2024"; # Added 2025-10-19
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
+  opusTools = warnAlias "'opusTools' has been renamed to 'opus-tools'" opus-tools; # Added 2026-02-12
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
   ortp = throw "'ortp' has been moved to 'linphonePackages.ortp'"; # Added 2025-09-20
   OSCAR = throw "'OSCAR' has been renamed to/replaced by 'oscar'"; # Converted to throw 2025-10-27
