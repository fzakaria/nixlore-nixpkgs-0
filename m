From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] removed extra comment
Date: Tue, 25 Nov 2025 18:48:53 +0000
Message-ID: <465019.patch.cbbee8af0614@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/cbbee8af06141ef1fcfd921cecab9e3ac3182b6a
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 975cfb2f7c40..80032d7265a4 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -63,7 +63,6 @@ flutter335.buildFlutterApplication {
   # Git dependencies from pubspec.lock.json
   gitHashes =
     let
-      # Most dependencies come from DonutWare/media-kit with shared hash
       media_kit-hash = "sha256-Vw/XMFa4TBHS69fJcnCOKfEuTCuZ+Yqdz/WPMLIXQEk=";
     in
     {
@@ -163,17 +162,19 @@ flutter335.buildFlutterApplication {
   # Wrap the executable to find libraries loaded at runtime (dlopen)
   postFixup = ''
     wrapProgram $out/bin/Fladder \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
-        libpulseaudio
-        libepoxy
-        alsa-lib
-        mpv
-        sqlite
-        libGL
-        libx11
-        libgbm
-        libdrm
-      ]}
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libpulseaudio
+          libepoxy
+          alsa-lib
+          mpv
+          sqlite
+          libGL
+          libx11
+          libgbm
+          libdrm
+        ]
+      }
   '';
 
   desktopItems = [
