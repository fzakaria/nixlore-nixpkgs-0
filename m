From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] piper-tts: add withFfplay to play synthesized audio directly
Date: Mon, 27 Jul 2026 15:40:46 +0000
Message-ID: <546341.patch.b08e0b8dcc3b@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341/commits/b08e0b8dcc3b942477f1067fe11600a1886e3bcc
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a withFfplay flag that puts ffmpeg on PATH via makeWrapperArgs,
so piper's output can be piped straight to ffplay in the terminal
instead of requiring a separate audio player.

Assisted-by: Claude Sonnet 5 Medium
---
 pkgs/by-name/pi/piper-tts/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index 00000dc0d5f4..025dcac684f2 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -11,6 +11,7 @@
   # runtime
   espeak-ng,
   onnxruntime,
+  ffmpeg,
 
   # check
   gtest,
@@ -19,6 +20,7 @@
   withTrain ? true,
   withHTTP ? true,
   withAlignment ? true,
+  withFfplay ? false,
 }:
 
 let
@@ -123,6 +125,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ++ lib.optionals withHTTP finalAttrs.passthru.optional-dependencies.http
     ++ lib.optionals withAlignment finalAttrs.passthru.optional-dependencies.alignment;
 
+  makeWrapperArgs = lib.optionals withFfplay [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg ])
+  ];
+
   optional-dependencies = {
     train =
       with python3Packages;
@@ -176,6 +185,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
       };
+
+      all-flags-flipped = callPackage ./package.nix {
+        withTrain = false;
+        withHTTP = false;
+        withAlignment = false;
+        withFfplay = true;
+      };
     };
     updateScript = nix-update-script { };
   };
