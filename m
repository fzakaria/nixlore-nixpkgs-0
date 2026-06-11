From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.supertonic: init at 1.3.1
Date: Thu, 11 Jun 2026 21:19:59 +0000
Message-ID: <530862.patch.4d1b7ff3e0e2@nixpkgs.nixlore.dev>
In-Reply-To: <530862@nixpkgs.nixlore.dev>
References: <530862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530862/commits/4d1b7ff3e0e2c684b5408c6d499908e9a1fa61cc
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-4-6)
---
 .../python-modules/supertonic/default.nix     | 183 ++++++++++++++++++
 .../python-modules/supertonic/model.nix       |  72 +++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 257 insertions(+)
 create mode 100644 pkgs/development/python-modules/supertonic/default.nix
 create mode 100644 pkgs/development/python-modules/supertonic/model.nix

diff --git a/pkgs/development/python-modules/supertonic/default.nix b/pkgs/development/python-modules/supertonic/default.nix
new file mode 100644
index 000000000000..826dc5426eed
--- /dev/null
+++ b/pkgs/development/python-modules/supertonic/default.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  runCommand,
+  setuptools,
+  wheel,
+  onnxruntime,
+  numpy,
+  soundfile,
+  huggingface-hub,
+  sounddevice,
+  fastapi,
+  uvicorn,
+  pydantic,
+  python-multipart,
+  curl,
+  pytest,
+  testers,
+  pythonOlder,
+}:
+
+let
+  model = import ./model.nix { inherit fetchurl runCommand; };
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "supertonic";
+  version = "1.3.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "supertone-inc";
+    repo = "supertonic-py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FEs511UjMTkgDptxDuBNUTkhTwuv/vp3R3cDfApsNKA=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    fastapi
+    huggingface-hub
+    numpy
+    onnxruntime
+    pydantic
+    python-multipart
+    soundfile
+    uvicorn
+  ];
+
+  optional-dependencies = {
+    playback = [ sounddevice ];
+  };
+
+  pythonImportsCheck = [ "supertonic" ];
+
+  passthru = {
+    # Pre-fetched supertonic-3 model weights.  Usage:
+    #   SUPERTONIC_CACHE_DIR=${python3Packages.supertonic.model} supertonic tts ...
+    inherit model;
+
+    tests = {
+      # Verify `supertonic version` reports the expected version string.
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "supertonic version";
+      };
+
+      pytest =
+        runCommand "supertonic-pytest"
+          {
+            src = finalAttrs.src;
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              pytest
+            ];
+          }
+          ''
+            unpackPhase
+            export HOME=$(mktemp -d)
+            export SUPERTONIC_CACHE_DIR=${model}
+            pytest
+            touch "$out"
+          '';
+
+      # Synthesise a short phrase and check that a non-empty WAV is written.
+      basic-tts =
+        runCommand "supertonic-basic-tts"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            export SUPERTONIC_CACHE_DIR=${model}
+            export HOME=$(mktemp -d)
+            supertonic tts "Hello, Nix!" -o "$TMPDIR/out.wav"
+            test -s "$TMPDIR/out.wav"
+            touch "$out"
+          '';
+
+      # Confirm all ten built-in voice styles are reported by list-voices.
+      list-voices =
+        runCommand "supertonic-list-voices"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            export SUPERTONIC_CACHE_DIR=${model}
+            export HOME=$(mktemp -d)
+            voices=$(supertonic list-voices)
+            for v in F1 F2 F3 F4 F5 M1 M2 M3 M4 M5; do
+              echo "$voices" | grep -q "$v"
+            done
+            touch "$out"
+          '';
+
+      # Start the HTTP server and exercise /v1/health and /v1/tts.
+      serve =
+        runCommand "supertonic-serve"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              curl
+            ];
+          }
+          ''
+            export SUPERTONIC_CACHE_DIR=${model}
+            export HOME=$(mktemp -d)
+            PORT=7789
+
+            supertonic serve --port "$PORT" --log-level warning \
+              >"$TMPDIR/serve.log" 2>&1 &
+            SERVER_PID=$!
+            trap 'kill "$SERVER_PID" 2>/dev/null || true; wait "$SERVER_PID" 2>/dev/null || true' EXIT
+
+            # Poll /v1/health until the model finishes loading (up to 90 s).
+            for i in $(seq 1 90); do
+              if curl -sf "http://127.0.0.1:$PORT/v1/health" | grep -q '"status":"ok"'; then
+                break
+              fi
+              sleep 1
+            done
+            curl -sf "http://127.0.0.1:$PORT/v1/health" | grep -q '"status":"ok"'
+
+            # Synthesise speech via the REST API and verify non-empty audio.
+            curl -sf -X POST "http://127.0.0.1:$PORT/v1/tts" \
+              -H "Content-Type: application/json" \
+              -d '{"text":"Hello, Nix!","voice":"M1"}' \
+              -o "$TMPDIR/serve-out.wav"
+            test -s "$TMPDIR/serve-out.wav"
+
+            touch "$out"
+          '';
+    };
+  };
+
+  meta = {
+    description = "Lightning-fast on-device multilingual TTS via ONNX Runtime";
+    longDescription = ''
+      Supertonic is a 99M-parameter open-weight text-to-speech system that runs
+      fully on-device via ONNX Runtime — no GPU, cloud service, or API key
+      required.  It supports 31 languages, produces 44.1 kHz audio, and exposes
+      both a Python API and a CLI.
+
+      The model weights are downloaded from Hugging Face Hub on first use and
+      are governed by the Open RAIL-M licence rather than the MIT licence that
+      covers the Python code packaged here.  Pre-fetched weights are available
+      via passthru.model.
+    '';
+    homepage = "https://github.com/supertone-inc/supertonic";
+    changelog = "https://github.com/supertone-inc/supertonic-py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "supertonic";
+    maintainers = with lib.maintainers; [ io12 ];
+  };
+})
diff --git a/pkgs/development/python-modules/supertonic/model.nix b/pkgs/development/python-modules/supertonic/model.nix
new file mode 100644
index 000000000000..b3fb662d70ec
--- /dev/null
+++ b/pkgs/development/python-modules/supertonic/model.nix
@@ -0,0 +1,72 @@
+{ fetchurl, runCommand }:
+
+let
+  # Pinned HuggingFace revision for supertonic-3 — matches MODEL_CONFIGS in
+  # supertonic/config.py so this derivation and the runtime download path use
+  # the same commit.
+  modelRev = "724fb5abbf5502583fb520898d45929e62f02c0b";
+  modelBase = "https://huggingface.co/Supertone/supertonic-3/resolve/${modelRev}";
+
+  fetchModelFile =
+    path: hash:
+    fetchurl {
+      url = "${modelBase}/${path}";
+      inherit hash;
+    };
+in
+
+# Pre-fetched supertonic-3 model weights assembled into the directory layout
+# the loader expects.  Set SUPERTONIC_CACHE_DIR to point at this derivation to
+# run the CLI offline.
+#
+# The model weights are distributed under the Open RAIL-M licence (use
+# restrictions apply; see the LICENSE file in the HuggingFace repo).
+runCommand "supertonic-3-model"
+  {
+    meta.license = {
+      fullName = "Open RAIL-M License";
+      url = "https://huggingface.co/Supertone/supertonic-3/blob/${modelRev}/LICENSE";
+      free = false;
+    };
+  }
+  ''
+    mkdir -p "$out/onnx" "$out/voice_styles"
+
+    # TTS graph config + unicode tokeniser
+    ln -s ${fetchModelFile "onnx/tts.json" "sha256-QgeNOu8c1Dq0MCHzxU9H0tdc60519ifxGIkBKLBqDQk="} \
+      "$out/onnx/tts.json"
+    ln -s ${fetchModelFile "onnx/unicode_indexer.json" "sha256-m/c0bkOIOoH4ZFyBIk94bUPFtX82QfbnZxp9bEk8sk8="} \
+      "$out/onnx/unicode_indexer.json"
+
+    # ONNX model components (hashes verified against HuggingFace LFS metadata)
+    ln -s ${fetchModelFile "onnx/duration_predictor.onnx" "sha256-w+uRQU1f+KeiObf+njTn4r+KgUDYN1/7FHGLHGOTJds="} \
+      "$out/onnx/duration_predictor.onnx"
+    ln -s ${fetchModelFile "onnx/text_encoder.onnx" "sha256-x779XqjDEZdp6KbBSGxO3Go7yDZcZ2IciBu7d0uZAv8="} \
+      "$out/onnx/text_encoder.onnx"
+    ln -s ${fetchModelFile "onnx/vector_estimator.onnx" "sha256-iDrIaOoCde8OmRUk3GTxazwDdu/XwyCva1P1t4DXxhw="} \
+      "$out/onnx/vector_estimator.onnx"
+    ln -s ${fetchModelFile "onnx/vocoder.onnx" "sha256-CF3nbdjo1YNtbKZoJmAfYVk5IY+Q5Rn3DuijbtKkxLo="} \
+      "$out/onnx/vocoder.onnx"
+
+    # Voice style presets (F1–F5 female, M1–M5 male)
+    ln -s ${fetchModelFile "voice_styles/F1.json" "sha256-u97G7gAjHCx0KtBUg99TNMqztS/aO6OOagcFnEVj28I="} \
+      "$out/voice_styles/F1.json"
+    ln -s ${fetchModelFile "voice_styles/F2.json" "sha256-fHIsanJwexp38DXWfw0TUboYdzjgb3aD6McrHfNHf8Y="} \
+      "$out/voice_styles/F2.json"
+    ln -s ${fetchModelFile "voice_styles/F3.json" "sha256-EvbvJXO6ot76ESgGnLWfID46tnySr3e0Lfig46L3xqs="} \
+      "$out/voice_styles/F3.json"
+    ln -s ${fetchModelFile "voice_styles/F4.json" "sha256-wvp2TBIlp238Pixz6KpPcNnuSHk4YOs0wpX/8BwuAys="} \
+      "$out/voice_styles/F4.json"
+    ln -s ${fetchModelFile "voice_styles/F5.json" "sha256-RZZuczFkFWJs9Bp9HG87THDbwbor7lwZeO8M4zJE/I0="} \
+      "$out/voice_styles/F5.json"
+    ln -s ${fetchModelFile "voice_styles/M1.json" "sha256-41YEaH9dI2lLjpFZOpPuwOTspsCwK7jtaROasuprCls="} \
+      "$out/voice_styles/M1.json"
+    ln -s ${fetchModelFile "voice_styles/M2.json" "sha256-t2y/YrrHB8cQzwrlq6XjHuoaYzmpc0v64zq5hJlTSlA="} \
+      "$out/voice_styles/M2.json"
+    ln -s ${fetchModelFile "voice_styles/M3.json" "sha256-6hrDXMuRsNfsrVM6L70O7BDJFRPYlR47Jfu6mZVOFZs="} \
+      "$out/voice_styles/M3.json"
+    ln -s ${fetchModelFile "voice_styles/M4.json" "sha256-yo7vrU/NmJyTeQMv8+UHOK3FR+614iG4JZOm17O6wwM="} \
+      "$out/voice_styles/M4.json"
+    ln -s ${fetchModelFile "voice_styles/M5.json" "sha256-3SK5J0AxQyH4rhHF6H+N1g0GDxXdOmMrWt939HH3evI="} \
+      "$out/voice_styles/M5.json"
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd369638c47a..ba98e8c40f0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19182,6 +19182,8 @@ self: super: with self; {
 
   superqt = callPackage ../development/python-modules/superqt { };
 
+  supertonic = callPackage ../development/python-modules/supertonic { };
+
   supervise-api = callPackage ../development/python-modules/supervise-api { };
 
   supervisor = callPackage ../development/python-modules/supervisor { };
