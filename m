From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] mlt: use pins.nix to pin ffmpeg_7
Date: Sun, 23 Nov 2025 21:57:46 +0000
Message-ID: <464396.patch.8d36c6ea6e76@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/8d36c6ea6e764fbb45686e2bec103e1559ea5e94
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlt/package.nix | 8 ++++----
 pkgs/by-name/ml/mlt/pins.nix    | 4 ++++
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ml/mlt/pins.nix

diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
index ae965a28077c..3b85c7970757 100644
--- a/pkgs/by-name/ml/mlt/package.nix
+++ b/pkgs/by-name/ml/mlt/package.nix
@@ -6,7 +6,7 @@
   cmake,
   pkg-config,
   which,
-  ffmpeg_7,
+  ffmpeg,
   fftw,
   frei0r,
   libdv,
@@ -71,8 +71,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    (opencv4.override { inherit ffmpeg_7; })
-    ffmpeg_7
+    (opencv4.override { ffmpeg_7 = ffmpeg; })
+    ffmpeg
     fftw
     frei0r
     libdv
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    ffmpeg = ffmpeg_7;
+    ffmpeg = ffmpeg;
   };
 
   passthru.updateScript = gitUpdater {
diff --git a/pkgs/by-name/ml/mlt/pins.nix b/pkgs/by-name/ml/mlt/pins.nix
new file mode 100644
index 000000000000..87892a11e15e
--- /dev/null
+++ b/pkgs/by-name/ml/mlt/pins.nix
@@ -0,0 +1,4 @@
+{ ffmpeg_7 }:
+{
+  ffmpeg = ffmpeg_7;
+}
