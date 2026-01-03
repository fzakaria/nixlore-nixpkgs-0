From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] portaudio: allow Windows builds
Date: Sat, 03 Jan 2026 16:07:48 +0000
Message-ID: <476638.patch.95c38da43035@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/95c38da43035a5b980ceff73e9d23345b228a6e6
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSYS2 ships mingw-w64-portaudio, so allow Windows/MinGW evaluation and build.

Gate Unix-only backends/dependencies so the MinGW build doesn't pull incompatible deps.

Reference: MSYS2 mingw-w64-portaudio packaging.
---
 pkgs/by-name/po/portaudio/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 2dc2b81a0e00..c8f8bb31e376 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -22,9 +22,12 @@ stdenv.mkDerivation rec {
     pkg-config
     which
   ];
-  buildInputs = [
-    libjack2
-  ]
+  buildInputs =
+    # PortAudio's JACK backend is not built on MinGW in MSYS2 (their mingw-w64-portaudio
+    # does not depend on jack2). Avoid pulling jack2 into the MinGW build.
+    lib.optionals (stdenv.hostPlatform.isUnix && lib.meta.availableOn stdenv.hostPlatform libjack2) [
+      libjack2
+    ]
   # Enabling alsa causes linux-only sources to be built
   ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
@@ -65,7 +68,8 @@ stdenv.mkDerivation rec {
     # Not exactly a bsd license, but alike
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lovek323 ];
-    platforms = lib.platforms.unix;
+    # MSYS2 ships portaudio for MinGW; allow Windows so pkgsCross.mingwW64 can evaluate it.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 
   passthru = {
