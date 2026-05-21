From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tplay: 0.6.3 -> 0.10.0
Date: Thu, 21 May 2026 16:17:42 +0000
Message-ID: <522710.patch.d5ee4999a548@nixpkgs.nixlore.dev>
In-Reply-To: <522710@nixpkgs.nixlore.dev>
References: <522710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522710/commits/d5ee4999a54890ed92c8730a50b9fe363754341c
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tplay/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
index 3ed6dc7de8d1..b70afc1859ac 100644
--- a/pkgs/by-name/tp/tplay/package.nix
+++ b/pkgs/by-name/tp/tplay/package.nix
@@ -4,30 +4,32 @@
   fetchFromGitHub,
   pkg-config,
   clang,
-  ffmpeg_6-headless,
+  ffmpeg-headless,
   openssl,
   alsa-lib,
-  opencv,
   makeWrapper,
+  mpv,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tplay";
-  version = "0.6.3";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "maxcurzi";
     repo = "tplay";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-JVkezG2bs99IFOTONeZZRljjbi0EhFf+DMxcfiWI4p4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xil60rQWLPpDpXTUES3hbO4I04M1H6kffu00teczjiQ=";
   };
 
-  cargoHash = "sha256-LHRTmjAwDPMOP6YQfL01leEzqRKtteU1cnUqL6UeWKk=";
+  cargoHash = "sha256-Ce5H1rUfZEoo6Wt7VZM1EIolQWJ8etCY+WDvqx/3L0k=";
   checkFlags = [
     # requires network access
     "--skip=pipeline::image_pipeline::tests::test_process"
     "--skip=pipeline::image_pipeline::tests::test_to_ascii"
     "--skip=pipeline::image_pipeline::tests::test_to_ascii_ext"
     "--skip=pipeline::runner::tests::test_time_to_send_next_frame"
+    "--skip=pipeline::runner::tests::test_playback_speed_affects_frame_duration"
+    "--skip=pipeline::runner::tests::test_playback_speed_clamping"
   ];
 
   nativeBuildInputs = [
@@ -35,18 +37,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     clang
     makeWrapper
+    ffmpeg-headless
   ];
 
   buildInputs = [
-    openssl.dev
-    alsa-lib.dev
-    ffmpeg_6-headless.dev
-    opencv
+    openssl
+    alsa-lib
+    ffmpeg-headless
+    mpv
   ];
 
   postFixup = ''
     wrapProgram $out/bin/tplay \
-      --prefix PATH : "${lib.makeBinPath [ ffmpeg_6-headless ]}"
+      --prefix PATH : "${lib.makeBinPath [ ffmpeg-headless ]}"
   '';
 
   meta = {
