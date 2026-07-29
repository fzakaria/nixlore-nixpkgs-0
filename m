From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomato-c: 0-unstable-2025-11-11 -> 1.2.2
Date: Wed, 29 Jul 2026 22:23:06 +0000
Message-ID: <547225.patch.56c4d16c73eb@nixpkgs.nixlore.dev>
In-Reply-To: <547225@nixpkgs.nixlore.dev>
References: <547225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547225/commits/56c4d16c73ebd3c96f96e93711d4bad0699e628e
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomato-c/package.nix | 68 +++++++++++++++++++---------
 1 file changed, 47 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/to/tomato-c/package.nix b/pkgs/by-name/to/tomato-c/package.nix
index 843a1991ef3e..8d6f971d2470 100644
--- a/pkgs/by-name/to/tomato-c/package.nix
+++ b/pkgs/by-name/to/tomato-c/package.nix
@@ -4,60 +4,86 @@
   fetchFromGitHub,
   libnotify,
   makeWrapper,
-  mpv,
+  makeDesktopItem,
+  copyDesktopItems,
   ncurses,
+  alsa-lib,
+  libpulseaudio,
   pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomato-c";
-  version = "0-unstable-2025-11-11";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "gabrielzschmitz";
     repo = "Tomato.C";
-    rev = "590224cbbf0f53f09d33080c4e83797a11ad02d1";
-    hash = "sha256-TVvCqWWjfFHcFOMEO9frfrs9638cOjkV8yvqavdzdmI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-by6ed/lZ2XABCMxjWN/iTKIg3cUX5+B/3s2oe3tzo8I=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     pkg-config
+    copyDesktopItems
   ];
 
   buildInputs = [
     libnotify
-    mpv
     ncurses
   ];
 
+  enableParallelBuilding = true;
   makeFlags = [
+    "-C build"
+    "DATAPREFIX=${placeholder "out"}/share/tomato"
     "PREFIX=${placeholder "out"}"
   ];
 
-  installFlags = [
-    "CPPFLAGS=$NIX_CFLAGS_COMPILE"
-    "LDFLAGS=$NIX_LDFLAGS"
-  ];
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 build/${finalAttrs.meta.mainProgram} $out/bin/${finalAttrs.meta.mainProgram}
+    wrapProgram "$out/bin/tomato" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          alsa-lib
+          libpulseaudio
+        ]
+      }
+    mkdir -p $out/share/tomato/{sprites,sounds,icons}
+    cp resources/sprites/*.asc $out/share/tomato/sprites/
+    cp resources/sounds/*.mp3 $out/share/tomato/sounds/
+    cp resources/icons/* $out/share/tomato/icons/
 
-  postFixup = ''
-    for file in $out/bin/*; do
-      wrapProgram $file \
-        --prefix PATH : ${
-          lib.makeBinPath [
-            libnotify
-            mpv
-          ]
-        }
-    done
+    runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Tomato.c";
+      desktopName = "Pomodoro timer";
+      comment = finalAttrs.meta.description;
+      icon = "tomato";
+      exec = finalAttrs.meta.mainProgram;
+      terminal = true;
+      categories = [ "Utility" ];
+      keywords = [
+        "pomodoro"
+        "productivity"
+        "timer"
+      ];
+    })
+  ];
+
   strictDeps = true;
 
   meta = {
     homepage = "https://github.com/gabrielzschmitz/Tomato.C";
-    description = "Pomodoro timer written in pure C";
-    license = lib.licenses.gpl3Plus;
+    description = "Terminal-based pomodoro timer written in pure C";
+    changelog = "https://github.com/gabrielzschmitz/Tomato.C/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
     mainProgram = "tomato";
     platforms = lib.platforms.unix;
