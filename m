From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] piper-tts: add binaries for the different entry points
Date: Mon, 27 Jul 2026 15:40:50 +0000
Message-ID: <546341.patch.8611a94f68ca@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341/commits/8611a94f68ca61f338fea0bc4a720c03998e33c8
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only exposes these entry points via
- `python3 -m piper.train`
- `python3 -m piper.http_server`
- `python3 -m piper.patch_voice_with_alignment`
with no console_scripts entry.

This commit patches setup.py to add entry points mirroring the existing
`piper`.
Guards have also been added for missing optional dependencies.
The toggles withTrain, withHTTP, and withAlignment also control
if the binaries are stripped from the install process.

Assisted-by: Claude Sonnet 5 Low
---
 .../pi/piper-tts/add-entry-points.patch       | 83 +++++++++++++++++++
 pkgs/by-name/pi/piper-tts/package.nix         | 15 ++++
 pkgs/by-name/pi/piper-tts/wrapper.nix         |  5 ++
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/pi/piper-tts/add-entry-points.patch

diff --git a/pkgs/by-name/pi/piper-tts/add-entry-points.patch b/pkgs/by-name/pi/piper-tts/add-entry-points.patch
new file mode 100644
index 000000000000..6d31e76a6ca1
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/add-entry-points.patch
@@ -0,0 +1,83 @@
+diff --git a/setup.py b/setup.py
+index d6f988f..7aeba9f 100644
+--- a/setup.py
++++ b/setup.py
+@@ -128,6 +128,9 @@ setup(
+     entry_points={
+         "console_scripts": [
+             "piper = piper.__main__:main",
++            "piper-train = piper.train.__main__:main",
++            "piper-server = piper.http_server:main",
++            "piper-alignment = piper.patch_voice_with_alignment:main",
+         ]
+     },
+ )
+diff --git a/src/piper/http_server.py b/src/piper/http_server.py
+index 901d6ae..513015b 100644
+--- a/src/piper/http_server.py
++++ b/src/piper/http_server.py
+@@ -10,8 +10,6 @@ from pathlib import Path
+ from typing import Any, Dict, List, Optional
+ from urllib.request import urlopen
+ 
+-from flask import Flask, render_template, request
+-
+ from . import PiperVoice, SynthesisConfig
+ from .download_voices import VOICES_JSON, download_voice
+ 
+@@ -20,6 +18,15 @@ _LOGGER = logging.getLogger()
+ 
+ def main() -> None:
+     """Run HTTP server."""
++
++    try:
++        from flask import Flask, render_template, request
++    except ImportError as e:
++        raise SystemExit(
++            "The HTTP server requires additional dependencies. "
++            "Install with: pip install piper-tts[http]"
++        ) from e
++
+     parser = argparse.ArgumentParser()
+     parser.add_argument("--host", default="0.0.0.0", help="HTTP server host")
+     parser.add_argument("--port", type=int, default=5000, help="HTTP server port")
+diff --git a/src/piper/train/__main__.py b/src/piper/train/__main__.py
+index e07c799..86edf23 100644
+--- a/src/piper/train/__main__.py
++++ b/src/piper/train/__main__.py
+@@ -1,8 +1,14 @@
+ import logging
+ 
+-import torch
+-from lightning.pytorch.callbacks import ModelCheckpoint
+-from lightning.pytorch.cli import LightningCLI
++try:
++    import torch
++    from lightning.pytorch.callbacks import ModelCheckpoint
++    from lightning.pytorch.cli import LightningCLI
++except ImportError as e:
++    raise SystemExit(
++        "Training requires additional dependencies. "
++        "Install with: pip install piper-tts[train]"
++    ) from e
+ 
+ from .vits.dataset import VitsDataModule
+ from .vits.lightning import VitsModel
+diff --git a/src/piper/patch_voice_with_alignment.py b/src/piper/patch_voice_with_alignment.py
+index 6487a9b..fc7d5ea 100644
+--- a/src/piper/patch_voice_with_alignment.py
++++ b/src/piper/patch_voice_with_alignment.py
+@@ -7,7 +7,13 @@ import argparse
+ import logging
+ from typing import Optional, Set
+ 
+-import onnx
++try:
++    import onnx
++except ImportError as e:
++    raise SystemExit(
++        "Alignment requires additional dependencies. "
++        "Install with: pip install piper-tts[alignment]"
++    ) from e
+ 
+ _LOGGER = logging.getLogger(__name__)
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index 6c5df66faefa..f34e4b5c3099 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -73,6 +73,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Add extra models flag to give extra non-voice modesl like g2pW
     # https://github.com/OHF-Voice/piper1-gpl/pull/245
     ./add-extra-models-flag.patch
+
+    # Add train, server, and alignment entry points
+    # https://github.com/OHF-Voice/piper1-gpl/pull/246
+    ./add-entry-points.patch
   ];
 
   build-system =
@@ -195,9 +199,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
     train=$out/${python3Packages.python.sitePackages}/piper/train/vits
     rm -v src/piper/train/vits/monotonic_align/{Makefile,setup.py,core.c,core.pyx}
     cp -Rv src/piper/train/vits $train/
+  ''
+  + lib.optionalString (!withTrain) ''
+    rm $out/bin/piper-train
+  ''
+  + lib.optionalString (!withHTTP) ''
+    rm $out/bin/piper-server
+  ''
+  + lib.optionalString (!withAlignment) ''
+    rm $out/bin/piper-alignment
   '';
 
   passthru = {
+    inherit withTrain withHTTP withAlignment;
+
     tests = {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/pi/piper-tts/wrapper.nix b/pkgs/by-name/pi/piper-tts/wrapper.nix
index 7cbce05847b2..8fbcc912f05c 100644
--- a/pkgs/by-name/pi/piper-tts/wrapper.nix
+++ b/pkgs/by-name/pi/piper-tts/wrapper.nix
@@ -36,5 +36,10 @@ symlinkJoin {
     wrapProgram $out/bin/piper \
       --add-flags "--data-dir $out/share/piper-voices" \
       --add-flags "--extra-models-dir $out/share/piper-extra-models-dir"
+  ''
+  + lib.optionalString piper-tts'.withHTTP ''
+    wrapProgram $out/bin/piper-server \
+      --add-flags "--data-dir $out/share/piper-voices" \
+      --add-flags "--extra-models-dir $out/share/piper-extra-models-dir"
   '';
 }
