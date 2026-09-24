From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-faster-whisper: 3.7.0 -> 3.8.1
Date: Thu, 24 Sep 2026 13:53:14 +0000
Message-ID: <566519.patch.883b9e01e90b@nixpkgs.nixlore.dev>
In-Reply-To: <566519@nixpkgs.nixlore.dev>
References: <566519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566519/commits/883b9e01e90bc39b47fd463132590608f7362800
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OHF-Voice/wyoming-faster-whisper/releases/tag/v3.8.0
https://github.com/OHF-Voice/wyoming-faster-whisper/releases/tag/v3.8.1
---
 .../home-automation/wyoming/faster-whisper.nix | 18 +++++++++++-------
 .../wy/wyoming-faster-whisper/package.nix      |  4 ++--
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index e1dff02b03f0..f774500dffa6 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -270,11 +270,13 @@ in
                   they guide the journey.
                 '';
                 description = ''
-                  Optional text to provide as a prompt for the first window. This can be used to provide, or
-                  "prompt-engineer" a context for transcription, e.g. custom vocabularies or proper nouns
-                  to make it more likely to predict those word correctly.
+                  Optional text to provide as a prompt for the first window.
+                  This can be used to provide, or "prompt-engineer" a context
+                  for transcription, e.g. custom vocabularies or proper nouns to
+                  make it more likely to predict those word correctly.
 
-                  Only supported when the {option}`sttLibrary` is `faster-whisper`.
+                  Only supported when the {option}`sttLibrary` is
+                  `faster-whisper`. Not supported with Distill whisper models.
                 '';
               };
 
@@ -354,9 +356,11 @@ in
           wantedBy = [
             "multi-user.target"
           ];
-          # https://github.com/rhasspy/wyoming-faster-whisper/issues/27
-          # https://github.com/NixOS/nixpkgs/issues/429974
-          environment."HF_HOME" = "/tmp";
+          environment = {
+            # https://github.com/OHF-Voice/wyoming-faster-whisper/blob/v3.8.1/Dockerfile#L42-L44
+            "HF_HOME" = "/tmp/huggingface";
+            "MODELSCOPE_CACHE" = "/tmp/modelscope";
+          };
           serviceConfig = {
             DynamicUser = true;
             User = "wyoming-faster-whisper";
diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index d71a090404d9..41e394c44a41 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-faster-whisper";
-  version = "3.7.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-faster-whisper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kzmE5v40gFQT2CjvuY2fQUZjjKFXOLqQTdeliJ9hILs=";
+    hash = "sha256-ciWOlcfYoA1/njH0k7oxgiJZYxRJpbAk6leWW9MFpg4=";
   };
 
   build-system = with python3Packages; [
