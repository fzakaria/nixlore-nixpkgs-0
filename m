From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tplay: fix build dependencies
Date: Sat, 15 Nov 2025 15:56:10 +0000
Message-ID: <461966.patch.76067f0d0294@nixpkgs.nixlore.dev>
In-Reply-To: <461966@nixpkgs.nixlore.dev>
References: <461966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461966/commits/76067f0d0294b7aa75013b971e37cc7dedb0b22c
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tplay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
index 52d870d29a56..936064f3410f 100644
--- a/pkgs/by-name/tp/tplay/package.nix
+++ b/pkgs/by-name/tp/tplay/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   clang,
-  ffmpeg-headless,
+  ffmpeg_6-headless,
   openssl,
   alsa-lib,
   opencv,
@@ -40,13 +40,13 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     openssl.dev
     alsa-lib.dev
-    ffmpeg-headless.dev
+    ffmpeg_6-headless.dev
     opencv
   ];
 
   postFixup = ''
     wrapProgram $out/bin/tplay \
-      --prefix PATH : "${lib.makeBinPath [ ffmpeg-headless ]}"
+      --prefix PATH : "${lib.makeBinPath [ ffmpeg_6-headless ]}"
   '';
 
   meta = {
