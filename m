From: "ElieLP" <elie973@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] localsend: fix blank text rendering on aarch64-linux
Date: Thu, 09 Jul 2026 17:09:38 +0000
Message-ID: <540057.patch.c8152dbdb111@nixpkgs.nixlore.dev>
In-Reply-To: <540057@nixpkgs.nixlore.dev>
References: <540057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540057/commits/c8152dbdb1111ca8e0622b3a5b1f156502569167
X-GitHub-Login: ElieLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-linux the Flutter engine fails to load the platform font, so
all text in the app renders blank while bundled font assets (e.g. the
MaterialIcons glyphs) draw fine. See
https://github.com/localsend/localsend/issues/2873.

Bundle Roboto as an app asset and set it as the default font family on
aarch64-linux, so text is drawn from a bundled font exactly like the
icons. x86_64-linux builds are byte-identical to before.

Assisted-by: Claude Code (Claude Fable 5, claude-fable-5)
---
 pkgs/by-name/lo/localsend/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 0db8997810e4..3274ae0be980 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -11,6 +11,7 @@
   undmg,
   makeBinaryWrapper,
   fetchpatch,
+  roboto,
 }:
 
 let
@@ -51,6 +52,38 @@ let
     postPatch = ''
       substituteInPlace lib/util/native/autostart_helper.dart \
         --replace-fail 'Exec=''${Platform.resolvedExecutable}' "Exec=localsend_app"
+    ''
+    # On aarch64-linux the Flutter engine fails to load the platform font, so
+    # all text renders blank while bundled font assets (e.g. the MaterialIcons
+    # glyphs) draw fine (https://github.com/localsend/localsend/issues/2873).
+    # Bundle Roboto as an app asset and use it as the default font family, so
+    # text is drawn from a bundled font exactly like the icons.
+    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      mkdir -p fonts
+      cp ${roboto}/share/fonts/truetype/Roboto-Regular.ttf fonts/
+      cp ${roboto}/share/fonts/truetype/Roboto-Medium.ttf fonts/
+      cp ${roboto}/share/fonts/truetype/Roboto-Bold.ttf fonts/
+      cp ${roboto}/share/fonts/truetype/Roboto-Italic.ttf fonts/
+      cp ${roboto}/share/fonts/truetype/Roboto-BoldItalic.ttf fonts/
+
+      substituteInPlace pubspec.yaml \
+        --replace-fail '  uses-material-design: true' '  uses-material-design: true
+        fonts:
+          - family: Roboto
+            fonts:
+              - asset: fonts/Roboto-Regular.ttf
+              - asset: fonts/Roboto-Medium.ttf
+                weight: 500
+              - asset: fonts/Roboto-Bold.ttf
+                weight: 700
+              - asset: fonts/Roboto-Italic.ttf
+                style: italic
+              - asset: fonts/Roboto-BoldItalic.ttf
+                weight: 700
+                style: italic'
+
+      substituteInPlace lib/config/theme.dart \
+        --replace-fail 'fontFamily = null;' "fontFamily = 'Roboto';"
     '';
 
     nativeBuildInputs = [
