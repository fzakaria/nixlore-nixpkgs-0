From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] blender: use pins.nix to pin ffmpeg_7
Date: Sun, 23 Nov 2025 21:57:43 +0000
Message-ID: <464396.patch.8905351026c4@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/8905351026c4328a39e1de8409f99f8a325e6021
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 4 ++--
 pkgs/by-name/bl/blender/pins.nix    | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bl/blender/pins.nix

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index c5ca3d1f982f..1cedbfce2aac 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -16,7 +16,7 @@
   embree,
   fetchzip,
   fetchFromGitHub,
-  ffmpeg_7,
+  ffmpeg,
   fftw,
   fftwFloat,
   freetype,
@@ -234,7 +234,7 @@ stdenv'.mkDerivation (finalAttrs: {
   buildInputs = [
     alembic
     boost
-    ffmpeg_7
+    ffmpeg
     fftw
     fftwFloat
     freetype
diff --git a/pkgs/by-name/bl/blender/pins.nix b/pkgs/by-name/bl/blender/pins.nix
new file mode 100644
index 000000000000..87892a11e15e
--- /dev/null
+++ b/pkgs/by-name/bl/blender/pins.nix
@@ -0,0 +1,4 @@
+{ ffmpeg_7 }:
+{
+  ffmpeg = ffmpeg_7;
+}
