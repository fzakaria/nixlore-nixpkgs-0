From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] higan: fix darwin build
Date: Tue, 01 Dec 2026 10:03:12 +0000
Message-ID: <596039.patch.56162d90896b@nixpkgs.nixlore.dev>
In-Reply-To: <596039@nixpkgs.nixlore.dev>
References: <596039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596039/commits/56162d90896b43eceec99a8bf40e5bde4d4ae465
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/hi/higan/package.nix             | 27 ++++++++++++++-----
 .../0003-hiro-cocoa-draw-in-bounds.patch      | 26 ++++++++++++++++++
 2 files changed, 46 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/hi/higan/patches/0003-hiro-cocoa-draw-in-bounds.patch

diff --git a/pkgs/by-name/hi/higan/package.nix b/pkgs/by-name/hi/higan/package.nix
index 04f940a5d658..f516c24615f2 100644
--- a/pkgs/by-name/hi/higan/package.nix
+++ b/pkgs/by-name/hi/higan/package.nix
@@ -2,6 +2,7 @@
   lib,
   SDL2,
   alsa-lib,
+  coreutils,
   fetchFromGitHub,
   gtk3,
   gtksourceview3,
@@ -12,6 +13,7 @@
   libao,
   libicns,
   libpulseaudio,
+  makeWrapper,
   openal,
   installShellFiles,
   pkg-config,
@@ -38,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libicns
+    makeWrapper
   ];
 
   buildInputs = [
@@ -62,8 +65,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/0001-include-cmath.patch
     # Uses png2icns instead of sips
     ./patches/0002-sips-to-png2icns.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # hiro's Cocoa label and viewport fill their dirty rect, which can be the
+    # whole window and paints over the video; fill only their own bounds, as in
+    # https://github.com/ares-emulator/ares/commit/693447d0e038188035d81e3d0d54c404e494efb1
+    ./patches/0003-hiro-cocoa-draw-in-bounds.patch
   ];
 
+  # nall/traits.hpp specializes std::is_signed for int128_t, which clang rejects by default
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-invalid-specialization";
+
   dontConfigure = true;
 
   enableParallelBuilding = true;
@@ -81,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
           "windows"
         else
           throw "Unknown platform for higan: ${stdenv.hostPlatform.system}";
+      hiro = if stdenv.hostPlatform.isDarwin then "cocoa" else "gtk3";
     in
     ''
       runHook preBuild
@@ -89,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
         compiler=${stdenv.cc.targetPrefix}c++ \
         platform=${platform} \
         openmp=true \
-        hiro=gtk3 \
+        hiro=${hiro} \
         build=accuracy \
         local=false \
         cores="cv fc gb gba md ms msx ngp pce sfc sg ws"
@@ -98,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
         compiler=${stdenv.cc.targetPrefix}c++ \
         platform=${platform} \
         openmp=true \
-        hiro=gtk3
+        hiro=${hiro}
 
       runHook postBuild
     '';
@@ -110,9 +123,10 @@ stdenv.mkDerivation (finalAttrs: {
   + (
     if stdenv.hostPlatform.isDarwin then
       ''
-        mkdir $out
-        mv higan/out/higan.app $out/
-        mv icarus/out/icarus.app $out/
+        mkdir -p $out/Applications $out/bin
+        mv higan-ui/out/higan.app icarus/out/icarus.app $out/Applications/
+        makeWrapper $out/Applications/higan.app/Contents/MacOS/higan $out/bin/higan
+        makeWrapper $out/Applications/icarus.app/Contents/MacOS/icarus $out/bin/icarus
       ''
     else
       ''
@@ -152,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
       cat <<EOF > $out/bin/higan-init.sh
       #!${runtimeShell}
 
-      cp --recursive --update $out/share/higan/System/ "${dest}"/
+      ${lib.getExe' coreutils "cp"} --recursive --update $out/share/higan/System/ "${dest}"/
 
       EOF
 
@@ -187,7 +201,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
 # TODO: select between Qt and GTK3
diff --git a/pkgs/by-name/hi/higan/patches/0003-hiro-cocoa-draw-in-bounds.patch b/pkgs/by-name/hi/higan/patches/0003-hiro-cocoa-draw-in-bounds.patch
new file mode 100644
index 000000000000..50351a06fefd
--- /dev/null
+++ b/pkgs/by-name/hi/higan/patches/0003-hiro-cocoa-draw-in-bounds.patch
@@ -0,0 +1,26 @@
+diff --git a/hiro/cocoa/widget/label.cpp b/hiro/cocoa/widget/label.cpp
+index 6fbe707..1e6bcff 100644
+--- a/hiro/cocoa/widget/label.cpp
++++ b/hiro/cocoa/widget/label.cpp
+@@ -19,7 +19,7 @@
+   if(auto backgroundColor = label->backgroundColor()) {
+     NSColor* color = NSMakeColor(backgroundColor);
+     [color setFill];
+-    NSRectFill(dirtyRect);
++    NSRectFill([self bounds]);
+   }
+ 
+   NSFont* font = hiro::pFont::create(label->font(true));
+diff --git a/hiro/cocoa/widget/viewport.cpp b/hiro/cocoa/widget/viewport.cpp
+index 51cfe59..35b43ba 100644
+--- a/hiro/cocoa/widget/viewport.cpp
++++ b/hiro/cocoa/widget/viewport.cpp
+@@ -17,7 +17,7 @@
+ 
+ -(void) drawRect:(NSRect)rect {
+   [[NSColor blackColor] setFill];
+-  NSRectFillUsingOperation(rect, NSCompositeSourceOver);
++  NSRectFillUsingOperation([self bounds], NSCompositeSourceOver);
+ }
+ 
+ -(BOOL) acceptsFirstResponder {
