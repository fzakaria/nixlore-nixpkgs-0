From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tg-timer: Use strictDeps, structuredAttrs, wrapGApps
Date: Wed, 04 Feb 2026 16:51:25 +0000
Message-ID: <486971.patch.c2f6f53da49f@nixpkgs.nixlore.dev>
In-Reply-To: <486971@nixpkgs.nixlore.dev>
References: <486971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486971/commits/c2f6f53da49f904ad854ff50d0db7f83b7f2b10b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix the mainProgram
---
 pkgs/by-name/tg/tg-timer/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tg/tg-timer/package.nix b/pkgs/by-name/tg/tg-timer/package.nix
index ab41af1a0bd5..08a842132ce0 100644
--- a/pkgs/by-name/tg/tg-timer/package.nix
+++ b/pkgs/by-name/tg/tg-timer/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   # Build binaries
   pkg-config,
+  wrapGAppsHook3,
   # Build libraries
   gtk3,
   portaudio,
@@ -30,9 +31,19 @@ stdenv.mkDerivation (finalAttrs: {
     ./audio.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    wrapGAppsHook3
     autoreconfHook
     pkg-config
+    (python3.pythonOnBuildForHost.withPackages (p: [
+      p.numpy
+      p.matplotlib
+      p.libtfr
+      p.scipy
+    ]))
   ];
 
   buildInputs = [
@@ -40,12 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     portaudio
     fftwFloat
     libjack2
-    (python3.withPackages (p: [
-      p.numpy
-      p.matplotlib
-      p.libtfr
-      p.scipy
-    ]))
   ];
 
   enableParallelBuilding = true;
@@ -68,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/xyzzy42/tg";
     changelog = "https://github.com/xyzzy42/tg/releases/tag/v${finalAttrs.version}-tpiepho";
     license = lib.licenses.gpl2Plus;
-    mainProgram = "tg";
+    mainProgram = "tg-timer";
     maintainers = with lib.maintainers; [ RossSmyth ];
   };
 })
