From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop-bin: add withAppleEmojis option
Date: Wed, 20 Aug 2025 00:29:52 +0000
Message-ID: <435132.patch.dea572f06da4@nixpkgs.nixlore.dev>
In-Reply-To: <435132@nixpkgs.nixlore.dev>
References: <435132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435132/commits/dea572f06da4004f7319bdb7881954dace068490
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/si/signal-desktop-bin/generic.nix | 52 +++++++++++--------
 .../by-name/si/signal-desktop-bin/package.nix |  5 +-
 .../signal-desktop-aarch64.nix                |  8 ++-
 .../si/signal-desktop-bin/signal-desktop.nix  |  8 ++-
 4 files changed, 45 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 9b0fd4aec65c..cd91ebfd4442 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -54,6 +54,8 @@
 
   # command line arguments which are always set e.g "--password-store=kwallet6"
   commandLineArgs,
+
+  withAppleEmojis,
 }:
 
 {
@@ -111,14 +113,12 @@ stdenv.mkDerivation rec {
   # (Alternatively we could try to patch the asar archive, but that requires a
   # few additional steps and might not be the best idea.)
 
-  src = fetchurl {
-    inherit url hash;
-    recursiveHash = true;
-    downloadToTemp = true;
-    nativeBuildInputs = [
-      (if ARCH == "x64" then dpkg else libarchive)
-      asar
-    ];
+  src =
+    fetchurl {
+      inherit url hash;
+      recursiveHash = true;
+      downloadToTemp = true;
+    }
     # Signal ships the Apple emoji set without a licence via an npm
     # package and upstream does not seem terribly interested in fixing
     # this; see:
@@ -132,15 +132,20 @@ stdenv.mkDerivation rec {
     # during `fetchurl` to ensure that the build doesn’t cache the
     # unlicensed emoji files, but the rest of the work is done in the
     # main derivation.
-    postFetch = ''
-      ${extractPkg}
-      asar extract "$out/${libdir}/resources/app.asar" $out/asar-contents
-      rm -r \
-        "$out/${libdir}/resources/app.asar"{,.unpacked} \
-        $out/asar-contents/images/emoji-sheet-32.webp \
-        $out/asar-contents/images/emoji-sheet-64.webp
-    '';
-  };
+    // lib.optionalAttrs (!withAppleEmojis) {
+      nativeBuildInputs = lib.optionals (!withAppleEmojis) [
+        (if ARCH == "x64" then dpkg else libarchive)
+        asar
+      ];
+      postFetch = lib.optionalString (!withAppleEmojis) ''
+        ${extractPkg}
+        asar extract "$out/${libdir}/resources/app.asar" $out/asar-contents
+        rm -r \
+          "$out/${libdir}/resources/app.asar"{,.unpacked} \
+          $out/asar-contents/images/emoji-sheet-32.webp \
+          $out/asar-contents/images/emoji-sheet-64.webp
+      '';
+    };
 
   nativeBuildInputs = [
     rsync
@@ -150,8 +155,8 @@ stdenv.mkDerivation rec {
     # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
     # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
     (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
-    libwebp
-  ];
+  ]
+  ++ lib.optionals (!withAppleEmojis) [ libwebp ];
 
   buildInputs = [
     alsa-lib
@@ -222,7 +227,8 @@ stdenv.mkDerivation rec {
 
     # Create required symlinks:
     ln -s libGLESv2.so "$out/lib/signal-desktop/libGLESv2.so.2"
-
+  ''
+  + (lib.optionalString (!withAppleEmojis) ''
     # Compress the emoji sheets to webp, as signal expects webp images. The flags used are the same as those used upstream.
     cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-32} -o asar-contents/images/emoji-sheet-32.webp
     cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-64} -o asar-contents/images/emoji-sheet-64.webp
@@ -241,7 +247,8 @@ stdenv.mkDerivation rec {
       --replace-fail \
         'emoji://jumbo?emoji=' \
         "file://$out/lib/signal-desktop/resources/app.asar/$emojiPrefix/"
-
+  '')
+  + ''
     # `asar(1)` copies files from the corresponding `.unpacked`
     # directory when extracting, and will put them back in the modified
     # archive if you don’t specify them again when repacking. Signal
@@ -295,7 +302,8 @@ stdenv.mkDerivation rec {
 
       lib.licenses.asl20 # noto-emoji
       lib.licenses.mit # emoji-data
-    ];
+    ]
+    ++ lib.optional withAppleEmojis lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       mic92
       equirosa
diff --git a/pkgs/by-name/si/signal-desktop-bin/package.nix b/pkgs/by-name/si/signal-desktop-bin/package.nix
index 79e6becbe892..dde3d97ae21c 100644
--- a/pkgs/by-name/si/signal-desktop-bin/package.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/package.nix
@@ -2,10 +2,11 @@
   stdenv,
   callPackage,
   commandLineArgs ? "",
+  withAppleEmojis ? false,
 }:
 if stdenv.hostPlatform.system == "aarch64-linux" then
-  callPackage ./signal-desktop-aarch64.nix { inherit commandLineArgs; }
+  callPackage ./signal-desktop-aarch64.nix { inherit commandLineArgs withAppleEmojis; }
 else if stdenv.hostPlatform.isDarwin then
   callPackage ./signal-desktop-darwin.nix { }
 else
-  callPackage ./signal-desktop.nix { inherit commandLineArgs; }
+  callPackage ./signal-desktop.nix { inherit commandLineArgs withAppleEmojis; }
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
index f13a40c87f29..f935ec39d393 100644
--- a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
@@ -1,5 +1,9 @@
-{ callPackage, commandLineArgs }:
-callPackage ./generic.nix { inherit commandLineArgs; } {
+{
+  callPackage,
+  commandLineArgs,
+  withAppleEmojis,
+}:
+callPackage ./generic.nix { inherit commandLineArgs withAppleEmojis; } {
   pname = "signal-desktop-bin";
   version = "7.64.0";
 
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
index e6a4bd11bb3d..c1cd7e1aec1c 100644
--- a/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
@@ -1,5 +1,9 @@
-{ callPackage, commandLineArgs }:
-callPackage ./generic.nix { inherit commandLineArgs; } rec {
+{
+  callPackage,
+  commandLineArgs,
+  withAppleEmojis,
+}:
+callPackage ./generic.nix { inherit commandLineArgs withAppleEmojis; } rec {
   pname = "signal-desktop-bin";
   version = "7.64.0";
 
