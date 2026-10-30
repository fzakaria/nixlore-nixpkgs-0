From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e57inspector.tests: Make vlm-screenshot-question more robust
Date: Fri, 30 Oct 2026 20:27:01 +0000
Message-ID: <581122.patch.228f0499c89b@nixpkgs.nixlore.dev>
In-Reply-To: <581122@nixpkgs.nixlore.dev>
References: <581122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581122/commits/228f0499c89bc200af06850e929123eef163ca6c
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I originally wrote this, I didn't figure that just asking
the model to output JSON via the system prompt is much more robust
than my custom `[output-end]` tag.

Instead, do some more robust searching of the JSON in the
llama-cpp-garbled output.

Also:

* Escape `screenshot` path.
* Don't rely on `assert` for Python control flow (optimisations disable it).
* More robust GPU disabling flags available since llama-cpp 0.8.0.
* Don't assume NixOS tests make screenshots always PNG.
* Be more explict in the question for `e57inspector`.

Assisted-By: Claude Opus 5.5, human review.
---
 nixos/tests/e57inspector.nix            |   4 +-
 nixos/tests/vlm-screenshot-question.nix | 118 ++++++++++++++++--------
 2 files changed, 80 insertions(+), 42 deletions(-)

diff --git a/nixos/tests/e57inspector.nix b/nixos/tests/e57inspector.nix
index 91c4bb90e996..9be2fb0a9584 100644
--- a/nixos/tests/e57inspector.nix
+++ b/nixos/tests/e57inspector.nix
@@ -44,9 +44,9 @@ in
     name = "e57inspector-screenshot-analysis";
     screenshot = "${vmTest}/screen.png";
     question = ''
-      Look at this screenshot of a desktop application.
+      Look at this screenshot of the e57inspector application.
       Answer: Does the application show that a file was loaded into it successfully?
-      For this, only scans matter, as there are no images in the file.
+      For this, only scans matter, as there are no images in the file, so an image count of 0 is fine.
       The inspector on the left should show child elements below 'Data 3D'.
     '';
   };
diff --git a/nixos/tests/vlm-screenshot-question.nix b/nixos/tests/vlm-screenshot-question.nix
index d0969192b528..f271905fdc4e 100644
--- a/nixos/tests/vlm-screenshot-question.nix
+++ b/nixos/tests/vlm-screenshot-question.nix
@@ -3,7 +3,7 @@
 # Similar to `wait_for_text()` in NixOS VM tests.
 #
 # Runs a VLM (Vision Language Model) on a screenshot and asserts that the
-# model's answer to a yes/no question ends with "YES".
+# model's answer to a yes/no question contains a bool response in a JSON field.
 #
 # This is useful to automatically test software that is otherwise
 # hard to test, e.g. "does this 3D program render the bunny correctly?".
@@ -23,6 +23,7 @@
       hash = "sha256-nEwdSKRi9/iDsomErE9C02bJxXNDTqtoVT4POL9+tQw=";
     }
   ),
+  # mmproj = "multimodal projector"
   mmproj ? (
     fetchurl {
       url = "https://huggingface.co/unsloth/gemma-4-E2B-it-GGUF/resolve/90f9618340396838ee7ff5b0ba2da27da62953d3/mmproj-F16.gguf";
@@ -35,28 +36,30 @@
   question,
 }:
 let
-
   analysisScript =
     writers.writePython3 "${name}-script" { flakeIgnore = [ "E501" ]; } # allow long lines
       ''
+        import json
         import os
-        import re
         import subprocess
+        import sys
         import time
 
+        SYSTEM_PROMPT = (
+            'Answer the user question, outputting valid JSON only.'
+            ' Schema: { "bool_answer": true | false, "explanation": "..." }'
+        )
+
         out = os.environ["out"]
-        screenshot = "${screenshot}"
-        # Using JSON here even permits preserving multi-line ASCII art questions and so on.
+        # Using JSON here safely escapes arbitrary strings into Python literals
+        # (and even permits preserving multi-line ASCII art questions and so on).
+        screenshot = ${builtins.toJSON "${screenshot}"}
         question = ${builtins.toJSON question}
 
-        # Build the full prompt with output markers for reliable extraction.
-        prompt = (
-            "Start your output with [output-start]."
-            f" {question}"
-            " Explain what you see, and your judgment."
-            " On the final line, output exactly YES or NO."
-            " Then immediately output [output-end] with nothing else after it."
-        )
+
+        def fail(message):
+            sys.exit(message)
+
 
         vlm_start = time.time()
         result = subprocess.run(
@@ -66,52 +69,87 @@ let
                 "--simple-io",  # disables the spinner whose backspace chars would corrupt captured output
                 "--reasoning", "off", "--temp", "0",
                 "--threads", "1",  # for determinism
-                "--n-gpu-layers", "0",  # force CPU-only (results on GPUs might be different and nondeterministic, see https://github.com/ggml-org/llama.cpp/pull/16016#issuecomment-3293505238)
+
+                # Force CPU-only, for both the text model and the multimodal projector
+                # (results on GPUs might be different and nondeterministic, see
+                # https://github.com/ggml-org/llama.cpp/pull/16016#issuecomment-3293505238).
+                "--device", "none",
+                "--n-gpu-layers", "0",
+                "--no-mmproj-offload",
+
                 "--model", "${model}",
                 "--mmproj", "${mmproj}",
                 "--image", screenshot,
-                "-p", prompt,
+                "-sys", SYSTEM_PROMPT,
+                "-p", question,
             ],
             capture_output=True,
             text=True,
-            # `OMP_NUM_THREADS=1` prevents OpenMP from spawning extra threads in the BLAS backend
-            # (OpenBLAS), which causes nondeterminism with `--image`; without `--image`, `--threads 1`
-            # alone is already deterministic (BLAS is not used for short text prompts).
+            # Limiting the BLAS backend (OpenBLAS) to one thread prevents nondeterminism with `--image`;
+            # without `--image`, `--threads 1` alone is already deterministic (BLAS is not used for short text prompts).
+            # Depending on how OpenBLAS is built, it spawns threads via OpenMP (`OMP_NUM_THREADS`)
+            # or its own pthreads pool (`OPENBLAS_NUM_THREADS`, legacy `GOTO_NUM_THREADS`),
+            # so set all of them.
             # Relevant code: https://github.com/ggml-org/llama.cpp/blob/80afa33aadcc4f71212b17e5e52904491c76b63e/ggml/src/ggml-blas/ggml-blas.cpp#L30-L148
             # PR to fix it in OpenBLAS: https://github.com/OpenMathLib/OpenBLAS/pull/5808
-            env={**os.environ, "OMP_NUM_THREADS": "1"},
+            env={
+                **os.environ,
+                "OMP_NUM_THREADS": "1",
+                "OPENBLAS_NUM_THREADS": "1",
+                "GOTO_NUM_THREADS": "1",
+            },
         )
         vlm_elapsed = time.time() - vlm_start
         output = result.stdout
         print(f"VLM inference took {vlm_elapsed:.1f}s")
-        print(f"VLM raw output: {repr(output)}")
+        print(f"VLM raw output: {output!r}")
         if result.returncode != 0:
             print(f"VLM stderr: {result.stderr}")
-        assert result.returncode == 0, f"llama-cli failed with exit code {result.returncode}"
+            fail(f"llama-cli failed with exit code {result.returncode}")
 
         print()
 
-        # Post-process: extract the answer between `[output-start]` and `[output-end]` markers.
-        # This is needed because llama-cli prints UI noise (banner,
-        # spinner, stats) to stdout alongside the model's response.
-        # TODO: Replace with `--quiet` once https://github.com/ggml-org/llama.cpp/pull/22848 is merged;
-        #       then also remove the markers from the prompt and the extraction below.
-        matches = re.findall(r"\[output-start\](.*?)\[output-end\]", output, re.DOTALL)
-        assert matches, (
-            f"VLM output did not contain [output-start]...[output-end] markers."
-            f" Raw output: {repr(output)}"
-        )
-        answer = matches[-1].strip()  # use last match (first may be prompt echo)
-        print("VLM answer:")
-        print(answer)
-        assert answer.upper().endswith("YES"), (
-            f"VLM did not confirm expected answer. Answer: {answer}"
-        )
+        # Post-process: extract the first JSON object that has a `bool_answer` key.
+        # This is needed because llama-cli prints UI noise (banner, stats) to stdout
+        # around the model's response, and the model may output its own decorations
+        # such as putting JSON in a Markdown code fence.
+        # `raw_decode()` ignores any trailing text after the JSON object.
+        # TODO: Simplify with `--quiet` once https://github.com/ggml-org/llama.cpp/pull/22848 is merged.
+        decoder = json.JSONDecoder()
+        j = None
+        index = output.find("{")
+        while index != -1:
+            try:
+                candidate, _ = decoder.raw_decode(output, index)
+            except json.JSONDecodeError:
+                candidate = None
+            if isinstance(candidate, dict) and "bool_answer" in candidate:
+                j = candidate
+                break
+            index = output.find("{", index + 1)
+
+        # On unexpected outputs, include the raw output in the error message on stderr
+        # (it's already included on stdout above in all cases).
+        if j is None:
+            fail(f"VLM output did not contain a valid JSON object with key 'bool_answer'. Raw output: {output!r}")
+
+        bool_answer = j.get("bool_answer")
+        explanation = j.get("explanation")
+        if not (isinstance(bool_answer, bool) and isinstance(explanation, str)):
+            fail(f'VLM output JSON was not of schema {{ "bool_answer": true | false, "explanation": "..." }}. Raw output: {output!r}')
+
+        print(f"Answer: {bool_answer}")
+        print(f"Explanation: {explanation}")
+        if not bool_answer:
+            fail(f"VLM did not confirm expected answer. Answer: {bool_answer}\nExplanation: {explanation}")
 
         os.makedirs(out, exist_ok=True)
-        with open(os.path.join(out, "vlm-answer.txt"), "w") as f:
-            f.write(answer + "\n")
-        os.symlink(screenshot, os.path.join(out, "screen.png"))
+        with open(os.path.join(out, "vlm-answer.json"), "w") as f:
+            json.dump(j, f, indent=2)
+            f.write("\n")
+        # Keep the original file extension, as the screenshot is not necessarily a PNG.
+        _, screenshot_ext = os.path.splitext(screenshot)
+        os.symlink(screenshot, os.path.join(out, f"screen{screenshot_ext}"))
       '';
 in
 runCommand name { } ''
