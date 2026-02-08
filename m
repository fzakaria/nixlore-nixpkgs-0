From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.Gifcurry: 3.0.0.1 -> 6.0.1.0, unbroken
Date: Sun, 08 Feb 2026 07:15:47 +0000
Message-ID: <488237.patch.5873fb22aafa@nixpkgs.nixlore.dev>
In-Reply-To: <488237@nixpkgs.nixlore.dev>
References: <488237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488237/commits/5873fb22aafa81901a31464aeec108256efddb59
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |   4 +-
 .../haskell-modules/gifcurry/default.nix      | 119 ++++++++++++++++++
 .../gifcurry/gifcurry-data-text-qualify.patch |  14 +++
 .../gifcurry/gifcurry-gtk3-deps.patch         |  14 +++
 .../gifcurry-gui-main-text-qualify.patch      |  12 ++
 .../gifcurry-gui-misc-text-qualify.patch      |  12 ++
 .../gifcurry/gifcurry-use-magick.patch        |  62 +++++++++
 7 files changed, 236 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/haskell-modules/gifcurry/default.nix
 create mode 100644 pkgs/development/haskell-modules/gifcurry/gifcurry-data-text-qualify.patch
 create mode 100644 pkgs/development/haskell-modules/gifcurry/gifcurry-gtk3-deps.patch
 create mode 100644 pkgs/development/haskell-modules/gifcurry/gifcurry-gui-main-text-qualify.patch
 create mode 100644 pkgs/development/haskell-modules/gifcurry/gifcurry-gui-misc-text-qualify.patch
 create mode 100644 pkgs/development/haskell-modules/gifcurry/gifcurry-use-magick.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bcbcf3ba0f12..df5557335164 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -14,7 +14,7 @@
 self: super:
 
 let
-  inherit (pkgs) fetchpatch lib;
+  inherit (pkgs) fetchpatch lib callPackage;
   inherit (lib) throwIfNot versionOlder;
 
   warnAfterVersion =
@@ -3010,6 +3010,8 @@ with haskellLib;
     + (drv.postPatch or "");
   }) super.pdftotext;
 
+  Gifcurry = callPackage ./gifcurry { };
+
   # QuickCheck <2.15
   # https://github.com/google/proto-lens/issues/403
   proto-lens-arbitrary = doJailbreak super.proto-lens-arbitrary;
diff --git a/pkgs/development/haskell-modules/gifcurry/default.nix b/pkgs/development/haskell-modules/gifcurry/default.nix
new file mode 100644
index 000000000000..4a3f86befc18
--- /dev/null
+++ b/pkgs/development/haskell-modules/gifcurry/default.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  applyPatches,
+  fetchFromGitHub,
+  fetchurl,
+  haskell,
+  haskellPackages,
+  makeBinaryWrapper,
+  wrapGAppsHook3,
+  gsettings-desktop-schemas,
+  gtk3,
+  gdk-pixbuf,
+  gst_all_1,
+  ffmpeg,
+  imagemagick,
+}:
+
+let
+  version = "6.0.1.0";
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "lettier";
+      repo = "gifcurry";
+      tag = version;
+      hash = "sha256-3xYGWIXLXxsjTgpEGObYG7z+WGFL2W+vUkGcBaGEEUE=";
+    };
+    patches = [
+      (fetchurl {
+        url = "https://github.com/nicholasmullikin/gifcurry/commit/621326558911f21cdb6fee6c787c17845d2d3a89.patch";
+        hash = "sha256-NkaSEwSKcBKPoWGmsVUIKJS3RPDKpk0X7z7iaHo8RLE=";
+      })
+      ./gifcurry-gtk3-deps.patch
+      ./gifcurry-data-text-qualify.patch
+      ./gifcurry-gui-misc-text-qualify.patch
+      ./gifcurry-gui-main-text-qualify.patch
+      ./gifcurry-use-magick.patch
+    ];
+  };
+
+  gstPluginsGood = gst_all_1.gst-plugins-good.override {
+    gtkSupport = true;
+  };
+
+  base = haskellPackages.callCabal2nix "gifcurry" src { };
+in
+haskell.lib.doJailbreak (
+  base.overrideAttrs (old: {
+    inherit src version;
+
+    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
+      makeBinaryWrapper
+      wrapGAppsHook3
+    ];
+    buildInputs = (old.buildInputs or [ ]) ++ [
+      gtk3
+      gdk-pixbuf
+      gsettings-desktop-schemas
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
+      gstPluginsGood
+      gst_all_1.gst-plugins-bad
+      gst_all_1.gst-plugins-ugly
+      gst_all_1.gst-libav
+    ];
+
+    gappsWrapperArgs = (old.gappsWrapperArgs or [ ]) ++ [
+      "--prefix"
+      "PATH"
+      ":"
+      "${lib.makeBinPath [
+        ffmpeg
+        imagemagick
+        gst_all_1.gstreamer
+      ]}"
+    ];
+
+    postFixup = (old.postFixup or "") + ''
+      gstPluginPath="${
+        lib.makeSearchPath "lib/gstreamer-1.0" [
+          gst_all_1.gst-plugins-base
+          gstPluginsGood
+          gst_all_1.gst-plugins-bad
+          gst_all_1.gst-plugins-ugly
+          gst_all_1.gst-libav
+        ]
+      }"
+      for exe in $out/bin/gifcurry_gui $out/bin/gifcurry_cli; do
+        if [ -e "$exe" ]; then
+          wrapProgram "$exe" --prefix PATH : "${
+            lib.makeBinPath [
+              ffmpeg
+              imagemagick
+              gst_all_1.gstreamer
+            ]
+          }" \
+          --prefix GST_PLUGIN_PATH : "$gstPluginPath" \
+          --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$gstPluginPath"
+        fi
+      done
+    '';
+
+    postInstall = (old.postInstall or "") + ''
+      install -Dm644 packaging/linux/common/com.lettier.gifcurry.desktop \
+        $out/share/applications/com.lettier.gifcurry.desktop
+      install -Dm644 packaging/linux/common/com.lettier.gifcurry.svg \
+        $out/share/icons/hicolor/scalable/apps/com.lettier.gifcurry.svg
+      install -Dm644 packaging/linux/common/com.lettier.gifcurry.appdata.xml \
+        $out/share/metainfo/com.lettier.gifcurry.appdata.xml
+    '';
+
+    meta = with lib; {
+      description = "Haskell-built video editor for GIF makers (GUI and CLI)";
+      homepage = "https://github.com/lettier/gifcurry";
+      license = licenses.bsd3;
+      mainProgram = "gifcurry_gui";
+      platforms = platforms.linux ++ platforms.darwin;
+    };
+  })
+)
diff --git a/pkgs/development/haskell-modules/gifcurry/gifcurry-data-text-qualify.patch b/pkgs/development/haskell-modules/gifcurry/gifcurry-data-text-qualify.patch
new file mode 100644
index 000000000000..2f6d2376669d
--- /dev/null
+++ b/pkgs/development/haskell-modules/gifcurry/gifcurry-data-text-qualify.patch
@@ -0,0 +1,14 @@
+diff --git a/src/lib/Gifcurry.hs b/src/lib/Gifcurry.hs
+index 0a5adb9..f862007 100644
+--- a/src/lib/Gifcurry.hs
++++ b/src/lib/Gifcurry.hs
+@@ -46,7 +46,8 @@ import Text.Printf
+ import Data.List (sortBy)
+ import Data.Maybe
+ import Data.Char
+-import Data.Text
++import Data.Text (Text, pack, unpack, strip)
++import qualified Data.Text as Data.Text
+ import Data.Either
+ import Data.Yaml
+ import qualified Data.ByteString.Char8 as DBC
diff --git a/pkgs/development/haskell-modules/gifcurry/gifcurry-gtk3-deps.patch b/pkgs/development/haskell-modules/gifcurry/gifcurry-gtk3-deps.patch
new file mode 100644
index 000000000000..81689d6664df
--- /dev/null
+++ b/pkgs/development/haskell-modules/gifcurry/gifcurry-gtk3-deps.patch
@@ -0,0 +1,14 @@
+--- a/Gifcurry.cabal
++++ b/Gifcurry.cabal
+@@ -149,9 +149,9 @@
+                       , gi-gio >= 2.0 && < 3.0
+                       , gi-glib >= 2.0 && < 3.0
+                       , gi-pango >= 1.0 && < 2.0
+-                      , gi-gdk >= 3.0 && < 4.0
++                      , gi-gdk3 >= 3.0 && < 4.0
+                       , gi-gdkpixbuf >= 2.0 && < 3.0
+-                      , gi-gtk >= 3.0 && < 4.0
++                      , gi-gtk3 >= 3.0 && < 4.0
+                       , gi-cairo >= 1.0 && < 2.0
+                       , gi-gstbase >= 1.0 && < 2.0
+                       , gi-gst >= 1.0 && < 2.0
diff --git a/pkgs/development/haskell-modules/gifcurry/gifcurry-gui-main-text-qualify.patch b/pkgs/development/haskell-modules/gifcurry/gifcurry-gui-main-text-qualify.patch
new file mode 100644
index 000000000000..d68e878fb937
--- /dev/null
+++ b/pkgs/development/haskell-modules/gifcurry/gifcurry-gui-main-text-qualify.patch
@@ -0,0 +1,12 @@
+--- a/src/gui/Main.hs
++++ b/src/gui/Main.hs
+@@ -17,7 +17,8 @@
+ import Text.Printf
+ import Data.Maybe
+ import Data.Either
+-import Data.Text
++import Data.Text (Text, pack)
++import qualified Data.Text as Data.Text
+ import Data.List
+ import Data.IORef
+ import Data.Int
diff --git a/pkgs/development/haskell-modules/gifcurry/gifcurry-gui-misc-text-qualify.patch b/pkgs/development/haskell-modules/gifcurry/gifcurry-gui-misc-text-qualify.patch
new file mode 100644
index 000000000000..e4e7e6639615
--- /dev/null
+++ b/pkgs/development/haskell-modules/gifcurry/gifcurry-gui-misc-text-qualify.patch
@@ -0,0 +1,12 @@
+--- a/src/gui/GuiMisc.hs
++++ b/src/gui/GuiMisc.hs
+@@ -21,7 +21,8 @@
+ import Data.Word
+ import Data.Maybe
+ import Data.Char
+-import Data.Text
++import Data.Text (Text)
++import qualified Data.Text as Data.Text
+ import Data.Time
+ import Data.List
+ import Data.GI.Base.Overloading
diff --git a/pkgs/development/haskell-modules/gifcurry/gifcurry-use-magick.patch b/pkgs/development/haskell-modules/gifcurry/gifcurry-use-magick.patch
new file mode 100644
index 000000000000..a12fea795e25
--- /dev/null
+++ b/pkgs/development/haskell-modules/gifcurry/gifcurry-use-magick.patch
@@ -0,0 +1,62 @@
+diff --git a/src/gui/GuiCapabilities.hs b/src/gui/GuiCapabilities.hs
+index 925daf5..49deb6d 100644
+--- a/src/gui/GuiCapabilities.hs
++++ b/src/gui/GuiCapabilities.hs
+@@ -63,7 +63,7 @@ checkCapabilitiesAndNotify
+         setLabelStyle "gifcurry-label-error"
+       (_:_:False:_) -> do
+         setImageToFile "data/error-icon.svg"
+-        setLabelText "ImageMagick convert not found. Cannot create GIFs."
++        setLabelText "ImageMagick magick not found. Cannot create GIFs."
+         setLabelStyle "gifcurry-label-error"
+       (_:_:_:False:_) -> do
+         setImageToFile "data/error-icon.svg"
+@@ -171,7 +171,7 @@ hasFfprobeWithVersion =
+ 
+ hasConvertWithVersion :: IO (Bool, Maybe (Int, Int, Int))
+ hasConvertWithVersion =
+-  hasProcessWithVersionNumber "convert" ["-version"]
++  hasProcessWithVersionNumber "magick" ["-version"]
+ 
+ hasIdentifyWithVersion :: IO (Bool, Maybe (Int, Int, Int))
+ hasIdentifyWithVersion =
+diff --git a/src/lib/Gifcurry.hs b/src/lib/Gifcurry.hs
+index 0a5adb9..f784aa8 100644
+--- a/src/lib/Gifcurry.hs
++++ b/src/lib/Gifcurry.hs
+@@ -1380,7 +1380,7 @@ annotateImage
+             , "sRGB"
+             ]
+         ++  [filePath]
+-  result <- tryProcess "convert" params
++  result <- tryProcess "magick" params
+   if isLeft result
+     then return result
+     else return $ Right $ "Annotated " ++ filePath
+@@ -1491,7 +1491,7 @@ mergeFramesIntoGif
+             , outputFile'
+             ]
+   printInfo $ "Saving your GIF to: " ++ outputFile'
+-  result <- tryProcess "convert" params
++  result <- tryProcess "magick" params
+   if isLeft result
+     then return result
+     else return $ Right outputFile'
+@@ -1513,7 +1513,7 @@ mergeFramesIntoVideo
+     printInfo "Converting the frames to the specified color count."
+     result' <-
+       tryProcess
+-        "convert"
++        "magick"
+         (   [ "-quiet"
+             , tempDir ++ [pathSeparator] ++ "extracted-frames_*." ++ frameFileExtension
+             ]
+@@ -1661,7 +1661,7 @@ getSansFontFamily fontFamilies
+ getFontFamilies
+   ::  IO [Text]
+ getFontFamilies = do
+-  (_, stdout', _) <- readProcessWithExitCode "convert" ["-list", "font"] []
++  (_, stdout', _) <- readProcessWithExitCode "magick" ["-list", "font"] []
+   let fontFamilies =
+         Prelude.map
+           (Data.Text.strip . Data.Text.drop 7 . Data.Text.strip)
