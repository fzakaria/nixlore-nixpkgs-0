From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.whisperx: 3.4.3 -> 3.7.4
Date: Sun, 02 Nov 2025 15:28:59 +0000
Message-ID: <457825.patch.59d0e803a262@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/59d0e803a2625446d3291f398e586123376f5eff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/m-bain/whisperX/compare/v3.4.3...v3.7.4

Changelog: https://github.com/m-bain/whisperX/releases/tag/v3.7.4
---
 .../python-modules/whisperx/default.nix       | 48 +++++++++++--------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
index 335ad245075e..5d6455de1321 100644
--- a/pkgs/development/python-modules/whisperx/default.nix
+++ b/pkgs/development/python-modules/whisperx/default.nix
@@ -8,14 +8,17 @@
   setuptools,
 
   # dependencies
+  av,
   ctranslate2,
   faster-whisper,
   nltk,
+  numpy,
   pandas,
   pyannote-audio,
   torch,
   torchaudio,
   transformers,
+  triton,
 
   # native packages
   ffmpeg,
@@ -35,29 +38,16 @@ let
 in
 buildPythonPackage rec {
   pname = "whisperx";
-  version = "3.4.3";
+  version = "3.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m-bain";
     repo = "whisperX";
     tag = "v${version}";
-    hash = "sha256-zx77Fx8KYTWCFcC6Uy6pbe8LJtXP3b6lkwuOSEEYJfU=";
+    hash = "sha256-wmCGHRx1JaOs5+7fp2jeh8PIR5dlmOl8hKrIw2550Bk=";
   };
 
-  build-system = [ setuptools ];
-
-  dependencies = [
-    ctranslate
-    faster-whisper
-    nltk
-    pandas
-    pyannote-audio # Missing from pyproject.toml, but used in `whisperx/vad.py`
-    torch
-    torchaudio
-    transformers
-  ];
-
   # As `makeWrapperArgs` does not apply to the module, and whisperx depends on `ffmpeg`,
   # we replace the `"ffmpeg"` string in `subprocess.run` with the full path to the binary.
   # This works for both the program and the module.
@@ -67,13 +57,29 @@ buildPythonPackage rec {
       '"ffmpeg"' '"${lib.getExe ffmpeg}"'
   '';
 
-  pythonRelaxDeps = [
-    # > Checking runtime dependencies for whisperx-3.3.2-py3-none-any.whl
-    # >   - faster-whisper==1.1.0 not satisfied by version 1.1.1
-    # This has been updated on main, so we expect this clause to be removed upon the next update.
-    "faster-whisper"
+  build-system = [ setuptools ];
 
-    "ctranslate2"
+  pythonRelaxDeps = [
+    "numpy"
+    "pandas"
+    "pyannote-audio"
+    "torch"
+    "torchaudio"
+  ];
+  dependencies = [
+    av
+    ctranslate
+    faster-whisper
+    nltk
+    numpy
+    pandas
+    pyannote-audio
+    torch
+    torchaudio
+    transformers
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+    triton
   ];
 
   # Import check fails due on `aarch64-linux` ONLY in the sandbox due to onnxruntime
