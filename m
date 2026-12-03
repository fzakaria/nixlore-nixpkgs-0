From: =?utf-8?q?Cl=C3=A9ment_Fournier?= <git@cfournier.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: use placeholder "out" in flutter extraWrapProgramArgs
Date: Thu, 03 Dec 2026 13:10:12 +0000
Message-ID: <597053.patch.244096e7dcba@nixpkgs.nixlore.dev>
In-Reply-To: <597053@nixpkgs.nixlore.dev>
References: <597053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597053/commits/244096e7dcba70c3a2e98fd12ab493b1ad88764e
X-GitHub-Login: oowekyala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3650b5b0e867, extraWrapProgramArgs is passed to wrapProgram
without eval, so "$out/..." is no longer expanded and the wrappers
contain the literal string $out. This commit uses placeholder "out"
instead.

Affects bluebubbles, commet-chat, interstellar, intiface-central,
kelivo, localsend, mangayomi, piliplus and simple-live-app.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/bl/bluebubbles/package.nix      | 2 +-
 pkgs/by-name/co/commet-chat/package.nix      | 2 +-
 pkgs/by-name/in/interstellar/package.nix     | 2 +-
 pkgs/by-name/in/intiface-central/package.nix | 2 +-
 pkgs/by-name/ke/kelivo/package.nix           | 2 +-
 pkgs/by-name/lo/localsend/linux.nix          | 2 +-
 pkgs/by-name/ma/mangayomi/package.nix        | 2 +-
 pkgs/by-name/pi/piliplus/package.nix         | 2 +-
 pkgs/by-name/si/simple-live-app/package.nix  | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index 090c55cf9f7f..e07028f71eb6 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -83,7 +83,7 @@ flutter344.buildFlutterApplication (finalAttrs: {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/bluebubbles/lib"
+    "${placeholder "out"}/app/bluebubbles/lib"
   ];
 
   meta = {
diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
index 4bdb6d095a68..3795b95b90a5 100644
--- a/pkgs/by-name/co/commet-chat/package.nix
+++ b/pkgs/by-name/co/commet-chat/package.nix
@@ -140,7 +140,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
     "--suffix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/commet-chat/lib"
+    "${placeholder "out"}/app/commet-chat/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
index cef4270b6785..74ae2efdb8de 100644
--- a/pkgs/by-name/in/interstellar/package.nix
+++ b/pkgs/by-name/in/interstellar/package.nix
@@ -75,7 +75,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/${finalAttrs.pname}/lib"
+    "${placeholder "out"}/app/${finalAttrs.pname}/lib"
   ];
 
   passthru = {
diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index 3ad6d78cd18a..5ed5d04a8bb0 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -157,7 +157,7 @@ flutter347.buildFlutterApplication {
   extraWrapProgramArgs = [
     "--set"
     "FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR"
-    "$out/app/intiface-central/lib"
+    "${placeholder "out"}/app/intiface-central/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/ke/kelivo/package.nix b/pkgs/by-name/ke/kelivo/package.nix
index 2b42729aa06a..c30cc75bbec4 100644
--- a/pkgs/by-name/ke/kelivo/package.nix
+++ b/pkgs/by-name/ke/kelivo/package.nix
@@ -39,7 +39,7 @@ flutter344.buildFlutterApplication (finalAttrs: {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/kelivo/lib"
+    "${placeholder "out"}/app/kelivo/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index bc2831db0ccf..3a7eeac1d519 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -90,7 +90,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/localsend/lib"
+    "${placeholder "out"}/app/localsend/lib"
   ];
 
   desktopItems = [
diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 34bd27b37f03..9a265fe1b87e 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -167,7 +167,7 @@ flutter347.buildFlutterApplication {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/mangayomi/lib"
+    "${placeholder "out"}/app/mangayomi/lib"
   ];
 
   passthru = {
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index dbd55ca788dc..698ce537ac14 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -123,7 +123,7 @@ flutter.buildFlutterApplication {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/piliplus/lib"
+    "${placeholder "out"}/app/piliplus/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/si/simple-live-app/package.nix b/pkgs/by-name/si/simple-live-app/package.nix
index 6b91f59c5c4c..9957b42f0d1b 100644
--- a/pkgs/by-name/si/simple-live-app/package.nix
+++ b/pkgs/by-name/si/simple-live-app/package.nix
@@ -51,7 +51,7 @@ flutter332.buildFlutterApplication (finalAttrs: {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "$out/app/simple-live-app/lib"
+    "${placeholder "out"}/app/simple-live-app/lib"
   ];
 
   passthru.updateScript = ./update.sh;
