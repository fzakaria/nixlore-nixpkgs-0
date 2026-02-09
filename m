From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/51] renpy: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:50 +0000
Message-ID: <488870.patch.58e6ee1dcbdd@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/58e6ee1dcbdd606997c1f388f92f526d7c377fee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpy/package.nix | 42 +++++++++++++++----------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index 69003c992bed..b99aa9d32ce1 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -65,23 +65,27 @@ stdenv.mkDerivation (finalAttrs: {
     tkinter
   ]);
 
-  RENPY_DEPS_INSTALL = lib.concatStringsSep "::" (
-    [
-      ffmpeg.lib
-      freetype
-      fribidi
-      glew.dev
-      harfbuzz.dev
-      libpng
-      SDL2
-      (lib.getDev SDL2)
-      zlib
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      libGL
-      libGLU
-    ]
-  );
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${python.pkgs.pygame-sdl2}/include";
+
+    RENPY_DEPS_INSTALL = lib.concatStringsSep "::" (
+      [
+        ffmpeg.lib
+        freetype
+        fribidi
+        glew.dev
+        harfbuzz.dev
+        libpng
+        SDL2
+        (lib.getDev SDL2)
+        zlib
+      ]
+      ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+        libGL
+        libGLU
+      ]
+    );
+  };
 
   enableParallelBuilding = true;
 
@@ -122,10 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  env = {
-    NIX_CFLAGS_COMPILE = "-I${python.pkgs.pygame-sdl2}/include";
-  };
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
