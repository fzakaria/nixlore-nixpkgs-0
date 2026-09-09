From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: use ffmpeg-headless
Date: Wed, 09 Sep 2026 23:34:28 +0000
Message-ID: <561760.patch.1adc4505e84e@nixpkgs.nixlore.dev>
In-Reply-To: <561760@nixpkgs.nixlore.dev>
References: <561760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561760/commits/1adc4505e84ee2f8b70ddfcfce4247a9e3310783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 02a5fbff8fb6..49f548adef2d 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -8,7 +8,7 @@
   SDL2,
   wget,
   which,
-  ffmpeg,
+  ffmpeg-headless,
   autoAddDriverRunpath,
   makeWrapper,
   nix-update-script,
@@ -110,7 +110,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     optional withSDL SDL2
-    ++ optional withFFmpegSupport ffmpeg
+    ++ optional withFFmpegSupport ffmpeg-headless
     ++ optionals cudaSupport cudaBuildInputs
     ++ optionals rocmSupport rocmBuildInputs
     ++ optionals vulkanSupport vulkanBuildInputs;
@@ -163,7 +163,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withFFmpegSupport ''
     wrapProgram "$out/bin/whisper-server" \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
   '';
 
   requiredSystemFeatures = optionals rocmSupport [ "big-parallel" ]; # rocmSupport multiplies build time by the number of GPU targets, which takes arround 30 minutes on a 16-cores system to build
