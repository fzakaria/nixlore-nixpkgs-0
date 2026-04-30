From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aaxtomp3: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 21:57:27 +0000
Message-ID: <515201.patch.4a78cc7ced12@nixpkgs.nixlore.dev>
In-Reply-To: <515201@nixpkgs.nixlore.dev>
References: <515201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515201/commits/4a78cc7ced12e1caf7b6544bf389f30c4e56f518
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. The script's own
uname-conditional logic sets \$FIND/\$GREP/\$SED to bare names and
verifies them via type -P, which resolves correctly against PATH (so
resholve's fix.\$FIND/\$GREP/\$SED was redundant).

The interactiveaaxtomp3 wrapper script's reference to the main binary
is now baked in via postPatch using placeholder "out", replacing
resholve's fix.\$AAXTOMP3 indirection.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/aa/aaxtomp3/package.nix | 71 ++++++++++++++--------------
 1 file changed, 35 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/aa/aaxtomp3/package.nix b/pkgs/by-name/aa/aaxtomp3/package.nix
index 8bbd43a58384..6e587d9ec873 100644
--- a/pkgs/by-name/aa/aaxtomp3/package.nix
+++ b/pkgs/by-name/aa/aaxtomp3/package.nix
@@ -1,5 +1,4 @@
 {
-  bash,
   bc,
   coreutils,
   fetchFromGitHub,
@@ -11,64 +10,64 @@
   jq,
   lame,
   lib,
+  makeWrapper,
   mediainfo,
   mp4v2,
   ncurses,
-  resholve,
+  stdenvNoCC,
 }:
 
-resholve.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "aaxtomp3";
   version = "1.3";
 
   src = fetchFromGitHub {
     owner = "krumpetpirate";
     repo = "aaxtomp3";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7a9ZVvobWH/gPxa3cFiPL+vlu8h1Dxtcq0trm3HzlQg=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   postPatch = ''
     substituteInPlace AAXtoMP3 \
-      --replace 'AAXtoMP3' 'aaxtomp3'
+      --replace-fail 'AAXtoMP3' 'aaxtomp3'
     substituteInPlace interactiveAAXtoMP3 \
-      --replace 'AAXtoMP3' 'aaxtomp3' \
-      --replace 'call="./aaxtomp3"' 'call="$AAXTOMP3"'
+      --replace-fail 'AAXtoMP3' 'aaxtomp3' \
+      --replace-fail 'call="./aaxtomp3"' 'call="${placeholder "out"}/bin/aaxtomp3"'
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm 755 AAXtoMP3 $out/bin/aaxtomp3
     install -Dm 755 interactiveAAXtoMP3 $out/bin/interactiveaaxtomp3
+
+    runHook postInstall
   '';
 
-  solutions.default = {
-    scripts = [
-      "bin/aaxtomp3"
-      "bin/interactiveaaxtomp3"
-    ];
-    interpreter = "${bash}/bin/bash";
-    inputs = [
-      bc
-      coreutils
-      ffmpeg
-      findutils
-      gawk
-      gnugrep
-      gnused
-      jq
-      lame
-      mediainfo
-      mp4v2
-      ncurses
-    ];
-    keep."$call" = true;
-    fix = {
-      "$AAXTOMP3" = [ "${placeholder "out"}/bin/aaxtomp3" ];
-      "$FIND" = [ "find" ];
-      "$GREP" = [ "grep" ];
-      "$SED" = [ "sed" ];
-    };
-  };
+  postFixup =
+    let
+      runtimePath = lib.makeBinPath [
+        bc
+        coreutils
+        ffmpeg
+        findutils
+        gawk
+        gnugrep
+        gnused
+        jq
+        lame
+        mediainfo
+        mp4v2
+        ncurses
+      ];
+    in
+    ''
+      wrapProgram $out/bin/aaxtomp3 --prefix PATH : ${runtimePath}
+      wrapProgram $out/bin/interactiveaaxtomp3 --prefix PATH : ${runtimePath}
+    '';
 
   meta = {
     description = "Convert Audible's .aax filetype to MP3, FLAC, M4A, or OPUS";
@@ -76,4 +75,4 @@ resholve.mkDerivation rec {
     license = lib.licenses.wtfpl;
     maintainers = [ ];
   };
-}
+})
