From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyannote-audio: 4.0.3 -> 4.0.4
Date: Tue, 07 Apr 2026 14:10:01 +0000
Message-ID: <507622.patch.f02b94ea6243@nixpkgs.nixlore.dev>
In-Reply-To: <507622@nixpkgs.nixlore.dev>
References: <507622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507622/commits/f02b94ea624326cfb1c077268df791eac2bd6908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyannote-audio/default.nix      | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-audio/default.nix b/pkgs/development/python-modules/pyannote-audio/default.nix
index def0e82f09e4..547e58cec1a4 100644
--- a/pkgs/development/python-modules/pyannote-audio/default.nix
+++ b/pkgs/development/python-modules/pyannote-audio/default.nix
@@ -25,7 +25,6 @@
   pyannoteai-sdk,
   pytorch-metric-learning,
   safetensors,
-  soundfile,
   speechbrain,
   tensorboardx,
   torch,
@@ -43,17 +42,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyannote-audio";
-  version = "4.0.3";
+  version = "4.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-audio";
-    tag = version;
+    tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-tgXYcqkmMaEgFU55TQ5ESMNrZiBQkiVLmIoR1bhCOKI=";
+    hash = "sha256-mns5ooODnJBTfFlM4b0GOoWqeTeD2CEhMikby6WdIM4=";
   };
 
   build-system = [
@@ -82,7 +81,6 @@ buildPythonPackage rec {
     pyannoteai-sdk
     pytorch-metric-learning
     safetensors
-    soundfile
     speechbrain
     tensorboardx
     torch
@@ -144,10 +142,10 @@ buildPythonPackage rec {
   meta = {
     description = "Neural building blocks for speaker diarization: speech activity detection, speaker change detection, overlapped speech detection, speaker embedding";
     homepage = "https://github.com/pyannote/pyannote-audio";
-    changelog = "https://github.com/pyannote/pyannote-audio/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/pyannote/pyannote-audio/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       GaetanLepage
     ];
   };
-}
+})
