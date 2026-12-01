From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opengothic: add darwin support
Date: Tue, 01 Dec 2026 20:26:57 +0000
Message-ID: <596247.patch.a6ff97fed6fe@nixpkgs.nixlore.dev>
In-Reply-To: <596247@nixpkgs.nixlore.dev>
References: <596247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596247/commits/a6ff97fed6fe7ce7478bae9010e1b57d6999a910
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opengothic/package.nix | 55 ++++++++++++++++++++++++--
 1 file changed, 51 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index 42beafece03e..e4799c1ddcc1 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -4,8 +4,10 @@
   fetchFromGitHub,
   fetchpatch,
   glslang,
+  imagemagick,
   lib,
   libglvnd,
+  libicns,
   libx11,
   libxcursor,
   makeWrapper,
@@ -40,9 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     glslang
     makeWrapper
     ninja
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    imagemagick
+    libicns
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libglvnd
     libx11
@@ -55,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   # GCC 16 false positives turned fatal by upstream's -Werror: https://github.com/Try/OpenGothic/issues/1010
   # array-bounds in std::sort/std::vector::resize (https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124945),
   # stringop-overflow in the bounds-checked string_frm::implWrite (aarch64 only)
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds -Wno-error=stringop-overflow";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=array-bounds -Wno-error=stringop-overflow";
 
   installPhase = ''
     runHook preInstall
@@ -65,7 +71,48 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    contents=$out/Applications/OpenGothic.app/Contents
+    mkdir -p $contents/MacOS $contents/Resources
+    mv $out/bin/Gothic2Notr $contents/MacOS/
+    makeWrapper $contents/MacOS/Gothic2Notr $out/bin/Gothic2Notr
+
+    # upstream ships a single 246x256 icon
+    for size in 16 32 128 256; do
+      magick ../icon.ico -background none -gravity center -extent 256x256 \
+        -resize ''${size}x''${size} icon_$size.png
+    done
+    png2icns $contents/Resources/OpenGothic.icns icon_{16,32,128,256}.png
+
+    cat > $contents/Info.plist <<EOF
+    <?xml version="1.0" encoding="UTF-8"?>
+    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+    <plist version="1.0">
+    <dict>
+      <key>CFBundleExecutable</key>
+      <string>Gothic2Notr</string>
+      <key>CFBundleIconFile</key>
+      <string>OpenGothic</string>
+      <key>CFBundleIdentifier</key>
+      <string>opengothic.gothic2</string>
+      <key>CFBundleName</key>
+      <string>OpenGothic</string>
+      <key>CFBundlePackageType</key>
+      <string>APPL</string>
+      <key>CFBundleShortVersionString</key>
+      <string>${finalAttrs.version}</string>
+      <key>CFBundleVersion</key>
+      <string>${finalAttrs.version}</string>
+      <key>LSApplicationCategoryType</key>
+      <string>public.app-category.role-playing-games</string>
+      <key>NSHighResolutionCapable</key>
+      <true/>
+    </dict>
+    </plist>
+    EOF
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/Gothic2Notr \
       --prefix LD_PRELOAD : "${lib.getLib alsa-lib}/lib/libasound.so.2"
   '';
@@ -77,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Try/OpenGothic";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.azahi ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "Gothic2Notr";
   };
 })
