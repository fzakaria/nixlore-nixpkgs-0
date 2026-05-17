From: "Lars W. Andersen" <lars@factus.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whisper-dictate: fix nixfmt formatting and add strictDeps/__structuredAttrs
Date: Sun, 17 May 2026 11:45:20 +0000
Message-ID: <521229.patch.1e75931a3b7e@nixpkgs.nixlore.dev>
In-Reply-To: <521229@nixpkgs.nixlore.dev>
References: <521229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521229/commits/1e75931a3b7e4404299d184ba179367edc011c69
X-GitHub-Login: Larswa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Apply nixfmt formatting (remove alignment padding, reformat args list)
- Add strictDeps = true (NPV-164)
- Add __structuredAttrs = true (NPV-166)
---
 pkgs/by-name/wh/whisper-dictate/package.nix | 68 ++++++++++++---------
 1 file changed, 39 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-dictate/package.nix b/pkgs/by-name/wh/whisper-dictate/package.nix
index 4e8896a0ddd9..ebb568d91757 100644
--- a/pkgs/by-name/wh/whisper-dictate/package.nix
+++ b/pkgs/by-name/wh/whisper-dictate/package.nix
@@ -1,36 +1,46 @@
-{ lib
-, python3
-, makeWrapper
-, stdenv
-, fetchFromGitHub
+{
+  lib,
+  python3,
+  makeWrapper,
+  stdenv,
+  fetchFromGitHub,
 }:
 
 let
-  pythonEnv = python3.withPackages (ps: with ps; [
-    faster-whisper
-    requests
-    numpy
-    sounddevice
-    pynput
-    pyperclip
-  ] ++ lib.optionals stdenv.isLinux [
-    evdev
-    scipy
-  ]);
-
-in stdenv.mkDerivation (finalAttrs: {
-  pname   = "whisper-dictate";
+  pythonEnv = python3.withPackages (
+    ps:
+    with ps;
+    [
+      faster-whisper
+      requests
+      numpy
+      sounddevice
+      pynput
+      pyperclip
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      evdev
+      scipy
+    ]
+  );
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "whisper-dictate";
   version = "0.2.23";
 
   src = fetchFromGitHub {
     owner = "FactusConsulting";
-    repo  = "whisper-dictate";
-    rev   = "v${finalAttrs.version}";
-    hash  = "sha256-Y93fRQNO+VCc+GXltV672r0zdFuOJkN2zRpslSx7Q/4=";
+    repo = "whisper-dictate";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Y93fRQNO+VCc+GXltV672r0zdFuOJkN2zRpslSx7Q/4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   dontBuild = true;
 
   installPhase = ''
@@ -46,17 +56,17 @@ in stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description  = "Local push-to-talk dictation using Whisper STT";
+    description = "Local push-to-talk dictation using Whisper STT";
     longDescription = ''
       App-agnostic push-to-talk dictation. Hold a key, speak quietly but clearly,
       release — the transcribed text is injected into whatever window has focus.
       Whisper runs fully locally on your own machine; nothing leaves the box.
     '';
-    homepage     = "https://github.com/FactusConsulting/whisper-dictate";
-    changelog    = "https://github.com/FactusConsulting/whisper-dictate/releases/tag/v${finalAttrs.version}";
-    license      = lib.licenses.mit;
-    maintainers  = with lib.maintainers; [ ];
-    platforms    = lib.platforms.unix;
-    mainProgram  = "whisper-dictate";
+    homepage = "https://github.com/FactusConsulting/whisper-dictate";
+    changelog = "https://github.com/FactusConsulting/whisper-dictate/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.unix;
+    mainProgram = "whisper-dictate";
   };
 })
