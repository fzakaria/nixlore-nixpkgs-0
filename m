From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uhexen2: fix build on darwin
Date: Sat, 05 Dec 2026 08:53:30 +0000
Message-ID: <597850.patch.3d1d374d218f@nixpkgs.nixlore.dev>
In-Reply-To: <597850@nixpkgs.nixlore.dev>
References: <597850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597850/commits/3d1d374d218fe2145587af458380cb249ec29389
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uh/uhexen2/package.nix | 30 +++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uh/uhexen2/package.nix b/pkgs/by-name/uh/uhexen2/package.nix
index 838da99860d5..3522fb5421b6 100644
--- a/pkgs/by-name/uh/uhexen2/package.nix
+++ b/pkgs/by-name/uh/uhexen2/package.nix
@@ -27,12 +27,14 @@ stdenv.mkDerivation {
 
   buildInputs = [
     SDL
-    alsa-lib
     libGL
     libogg
     libvorbis
     libmad
     xdelta
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
   ];
 
   strictDeps = true;
@@ -49,6 +51,27 @@ stdenv.mkDerivation {
     "h2patch"
   ];
 
+  # The darwin build uses prebuilt libraries from oslibs/macosx; use nixpkgs' instead
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm -r oslibs/macosx
+
+    # error: format string is not a string literal
+    substituteInPlace engine/h2shared/sys_osx.m \
+      --replace-fail '@"Hexen II Error", msg, @"OK", nil, nil' '@"Hexen II Error", @"%@", @"OK", nil, nil, msg'
+  '';
+
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeFlags+=(
+      "SDL_CFLAGS=$(sdl-config --cflags)"
+      "SDL_LIBS=$(sdl-config --libs)"
+      CODEC_INC=
+      CODEC_LINK=
+      USE_CODEC_FLAC=no
+      USE_CODEC_OPUS=no
+      USE_CODEC_MIKMOD=no
+    )
+  '';
+
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
   buildPhase = ''
@@ -60,8 +83,8 @@ stdenv.mkDerivation {
             "''${makeFlags[@]}"
             "''${buildFlags[@]}"
           )
-          echoCmd 'build flags' ""''${flagsArray[@]}""
-          make -C $makefile ""''${flagsArray[@]}""
+          echoCmd 'build flags' "''${flagsArray[@]}"
+          make -C $makefile "''${flagsArray[@]}"
           unset flagsArray
     done
     runHook postBuild
@@ -78,7 +101,6 @@ stdenv.mkDerivation {
   __structuredAttrs = true;
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Cross-platform port of Hexen II game";
     longDescription = ''
       Hammer of Thyrion (uHexen2) is a cross-platform port of Raven Software's Hexen II source.
