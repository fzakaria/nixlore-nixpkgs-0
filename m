From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.speechrecognition: cleanup, fix on darwin
Date: Wed, 27 May 2026 18:17:08 +0000
Message-ID: <524946.patch.99cfc03f72ef@nixpkgs.nixlore.dev>
In-Reply-To: <524946@nixpkgs.nixlore.dev>
References: <524946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524946/commits/99cfc03f72efe65b07a1ce1dd548d05fc202a91a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../speechrecognition/default.nix             | 44 ++++++++++++++-----
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index 5b4fa1d28b36..cb82eeea2a30 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -2,31 +2,49 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  cacert,
+
+  flac,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  standard-aifc,
+  typing-extensions,
+
+  # optional-dependencies
+  # assemblyai
+  requests,
+  # audio
+  pyaudio,
+  # cohere
   cohere,
+  # faster-whisper
   faster-whisper,
-  flac,
+  # google-cloud
   google-cloud-speech,
+  # grok
   groq,
   httpx,
-  openai-whisper,
+  # openai
   openai,
+  # pocketsphinx
   pocketsphinx,
-  pyaudio,
+  # whisper-local
+  openai-whisper,
+  soundfile,
+
+  # tests
   pytest-httpserver,
   pytestCheckHook,
-  requests,
   respx,
-  setuptools,
-  soundfile,
-  standard-aifc,
-  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "speechrecognition";
   version = "3.16.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Uberi";
@@ -35,8 +53,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-5BTwUzo2U7/VwmEqldxXddt/ByKebZKY1KhCEoIb9F8=";
   };
 
+  # Remove Bundled binaries
   postPatch = ''
-    # Remove Bundled binaries
     rm speech_recognition/flac-*
     rm -r third-party
 
@@ -75,12 +93,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     groq
+    pocketsphinx
     pytest-httpserver
     pytestCheckHook
-    pocketsphinx
     respx
   ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "speech_recognition" ];
 
@@ -94,6 +112,8 @@ buildPythonPackage (finalAttrs: {
     "tests/recognizers/test_vosk.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Speech recognition module for Python, supporting several engines and APIs, online and offline";
     homepage = "https://github.com/Uberi/speech_recognition";
