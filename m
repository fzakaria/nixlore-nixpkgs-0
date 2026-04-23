From: "danielo515" <rdanielo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge: add darwin support
Date: Thu, 23 Apr 2026 08:39:45 +0000
Message-ID: <512675.patch.0cb2bafaf8aa@nixpkgs.nixlore.dev>
In-Reply-To: <512675@nixpkgs.nixlore.dev>
References: <512675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512675/commits/0cb2bafaf8aa361233ba46ab74c0569d60b272e9
X-GitHub-Login: danielo515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds and runs correctly on aarch64-darwin but meta.platforms
was restricted to x86_64-linux only. Add macOS support by:
- Expanding meta.platforms to lib.platforms.linux ++ lib.platforms.darwin
- Making X11 buildInputs (libxcb, libxkbcommon, etc.) and zenity Linux-only
- Making Linux-specific postPatch steps (zenity path, scripts/linux/) conditional
- Skipping the glibc-specific catch2 patch on Darwin
- Disabling the headless installCheck on Darwin (Linux-only binary)
---
 pkgs/by-name/su/surge/package.nix | 58 ++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/su/surge/package.nix b/pkgs/by-name/su/surge/package.nix
index 505c2755f0c4..de5bdc54a60e 100644
--- a/pkgs/by-name/su/surge/package.nix
+++ b/pkgs/by-name/su/surge/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/3wrsA7aG7Jb4ehhnKRJ6hAH0Ir5EAvCypRbcKhBG/M=";
   };
 
-  patches = [
+  patches = lib.optionals stdenv.hostPlatform.isLinux [
     # Fix build error due to newer glibc version by upgrading lib "catch 2"
     # Issue: https://github.com/surge-synthesizer/surge/pull/4843
     # Patch: https://github.com/surge-synthesizer/surge/pull/4845
@@ -57,40 +57,48 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  buildInputs = [
-    cairo
-    libsndfile
-    libxcb
-    libxkbcommon
-    libxcb-util
-    libxcb-cursor
-    libxcb-keysyms
-    zenity
-    curl
-    rsync
-  ];
+  buildInputs =
+    [
+      cairo
+      libsndfile
+      curl
+      rsync
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libxcb
+      libxkbcommon
+      libxcb-util
+      libxcb-cursor
+      libxcb-keysyms
+      zenity
+    ];
 
   # Fix build with gcc 15
   env.NIX_CFLAGS_COMPILE = "-Wno-deprecated";
 
-  postPatch = ''
-    substituteInPlace src/common/SurgeStorage.cpp \
-      --replace "/usr/share/Surge" "$out/share/surge"
-    substituteInPlace src/linux/UserInteractionsLinux.cpp \
-      --replace '"zenity' '"${zenity}/bin/zenity'
-    patchShebangs scripts/linux/
-    cp -r $extraContent/Skins/ resources/data/skins
+  postPatch =
+    ''
+      substituteInPlace src/common/SurgeStorage.cpp \
+        --replace "/usr/share/Surge" "$out/share/surge"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace src/linux/UserInteractionsLinux.cpp \
+        --replace '"zenity' '"${zenity}/bin/zenity'
+      patchShebangs scripts/linux/
+    ''
+    + ''
+      cp -r $extraContent/Skins/ resources/data/skins
 
-    substituteInPlace libs/libsamplerate/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1..3.18)" "cmake_minimum_required(VERSION 3.10)"
-  '';
+      substituteInPlace libs/libsamplerate/CMakeLists.txt \
+        --replace-fail "cmake_minimum_required(VERSION 3.1..3.18)" "cmake_minimum_required(VERSION 3.10)"
+    '';
 
   installPhase = ''
     cd ..
     cmake --build build --config Release --target install-everything-global
   '';
 
-  doInstallCheck = true;
+  doInstallCheck = stdenv.hostPlatform.isLinux;
 
   installCheckPhase = ''
     export HOME=$(mktemp -d)
@@ -105,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://surge-synthesizer.github.io";
     license = lib.licenses.gpl3;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       magnetophon
     ];
