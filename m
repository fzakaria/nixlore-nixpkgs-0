From: "Julian Meisel" <1023650+neoscaler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpaca: add withOptionalDependencies flag
Date: Mon, 02 Nov 2026 19:45:24 +0000
Message-ID: <582380.patch.b32eaddb37f1@nixpkgs.nixlore.dev>
In-Reply-To: <582380@nixpkgs.nixlore.dev>
References: <582380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582380/commits/b32eaddb37f1186560485e7011e5fe11100201b0
X-GitHub-Login: neoscaler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra dependencies (speech-to-text, text-to-speech, image-tools) pull in
torch, spaCy, whisper and rembg, adding about 3.6 GiB to the closure. Alpaca
hides those features at runtime via importlib.util.find_spec when the modules
are absent, so make them opt-out.

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/al/alpaca/package.nix | 31 ++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 34a130714cd2..7b84ace947c9 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -22,6 +22,7 @@
   pipewire,
   glib-networking,
   bash,
+  withOptionalDependencies ? true,
 }:
 
 let
@@ -95,18 +96,24 @@ pythonPackages.buildPythonApplication rec {
     ++ markitdown.optional-dependencies.youtube-transcription
     ++ lib.concatAttrValues optional-dependencies;
 
-  optional-dependencies = with pythonPackages; {
-    speech-to-text = [
-      openai-whisper
-      pyaudio
-    ];
-    text-to-speech = [
-      kokoro
-      sounddevice
-      spacy-models.en_core_web_sm
-    ];
-    image-tools = [ rembg ];
-  };
+  # Speech-to-text, text-to-speech and background removal pull in several GiB
+  # (torch, spaCy, whisper). Alpaca hides these features via
+  # importlib.util.find_spec if the modules are absent.
+  optional-dependencies = lib.optionalAttrs withOptionalDependencies (
+    with pythonPackages;
+    {
+      speech-to-text = [
+        openai-whisper
+        pyaudio
+      ];
+      text-to-speech = [
+        kokoro
+        sounddevice
+        spacy-models.en_core_web_sm
+      ];
+      image-tools = [ rembg ];
+    }
+  );
 
   dontWrapGApps = true;
 
