From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultimate-doom-builder: drop gtk2, link libxfixes directly
Date: Sat, 25 Jul 2026 09:10:12 +0000
Message-ID: <545543.patch.df06bafc707d@nixpkgs.nixlore.dev>
In-Reply-To: <545543@nixpkgs.nixlore.dev>
References: <545543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545543/commits/df06bafc707d27d796f13de99fd59b23d604a3af
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UDB has no GTK code of its own. gtk2-x11 was serving two accidental
purposes here:

- providing the X11/extensions/Xfixes.h header that RawMouse.cpp
  includes, via gtk2's propagated inputs
- pulling libXfixes.so.3 into the process at runtime, as a dependency of
  libgtk-x11-2.0.so.0 which Mono dlopens from X11DesktopColors to read
  desktop theme colors

libBuilderNative.so calls XFixesShowCursor and XFixesHideCursor but was
linked with only -lX11 -ldl, leaving both symbols undefined and resolved
only by chance once Mono had loaded GTK:

  $ ldd -r libBuilderNative.so
  undefined symbol: XFixesShowCursor
  undefined symbol: XFixesHideCursor

Depend on libxfixes directly and link against it instead. Without GTK,
Windows Forms falls back to its built-in color scheme:

  Gtk not found (missing LD_LIBRARY_PATH to libgtk-x11-2.0.so.0?),
  using built-in colorscheme

Part of https://github.com/NixOS/nixpkgs/issues/410814

Assisted-by: Claude Code (claude-opus-5)
Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/ul/ultimate-doom-builder/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index f9fd4de287af..359cf9bd9ede 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -8,7 +8,7 @@
   libGL,
   libpng,
   libx11,
-  gtk2-x11,
+  libxfixes,
   makeDesktopItem,
   copyDesktopItems,
   unstableGitUpdater,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libpng
     libx11
-    gtk2-x11
+    libxfixes
   ];
 
   postPatch =
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       Source/Native/*.cpp \
       Source/Native/OpenGL/*.cpp \
       Source/Native/OpenGL/gl_load/*.c \
-      -lX11 -ldl
+      -lX11 -lXfixes -ldl
 
     runHook postBuild
   '';
@@ -92,11 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-fail mono ${mono}/bin/mono
     substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-fail Builder.exe $out/opt/UltimateDoomBuilder/Builder.exe
 
-    # GTK, OpenGL, and other libraries are loaded dynamically by Mono at runtime
+    # OpenGL and other libraries are loaded dynamically by Mono at runtime
     wrapProgram $out/opt/UltimateDoomBuilder/builder \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
-          gtk2-x11
           libGL
           libpng
           libx11
