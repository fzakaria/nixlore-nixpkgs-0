From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skippy: init at 0.80.0
Date: Fri, 30 Oct 2026 23:26:45 +0000
Message-ID: <581182.patch.8e089130c71d@nixpkgs.nixlore.dev>
In-Reply-To: <581182@nixpkgs.nixlore.dev>
References: <581182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581182/commits/8e089130c71d51aaa84c3ec0e0ae93a920fded63
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Antigravity (Gemini 4 Carbon)
---
 .../sk/skippy-native-runtime/package.nix      |   4 +-
 pkgs/by-name/sk/skippy/package.nix            | 147 ++++++++++++++++++
 2 files changed, 149 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sk/skippy/package.nix

diff --git a/pkgs/by-name/sk/skippy-native-runtime/package.nix b/pkgs/by-name/sk/skippy-native-runtime/package.nix
index 0d4db3b8e1ac..6ae5dd4cbb21 100644
--- a/pkgs/by-name/sk/skippy-native-runtime/package.nix
+++ b/pkgs/by-name/sk/skippy-native-runtime/package.nix
@@ -297,8 +297,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Patched llama.cpp libraries that Skippy and MeshLLM load for inference (${backend} backend)";
     longDescription = ''
-      The inference engine of mesh-llm, which bundles it; install mesh-llm
-      instead. The backend is chosen with `cudaSupport`, `rocmSupport`,
+      The inference engine of skippy and mesh-llm, which bundle it; install
+      those instead. The backend is chosen with `cudaSupport`, `rocmSupport`,
       `vulkanSupport` and `metalSupport` (the default on macOS), otherwise
       it is CPU only.
     '';
diff --git a/pkgs/by-name/sk/skippy/package.nix b/pkgs/by-name/sk/skippy/package.nix
new file mode 100644
index 000000000000..27edb69f8a23
--- /dev/null
+++ b/pkgs/by-name/sk/skippy/package.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  rustPlatform,
+  aws-lc,
+  curl,
+  fetchurl,
+  jq,
+  makeBinaryWrapper,
+  pkg-config,
+  runCommand,
+  versionCheckHook,
+  mesh-llm,
+}:
+
+let
+  # The same source, runtime bundle and environment as mesh-llm, which loads
+  # the same runtime.
+  inherit (mesh-llm) runtimeEnvironment runtimePrograms;
+  # GPU runtimes on Linux require a matching device at startup.
+  gpuRuntime =
+    !lib.elem mesh-llm.runtime.backend [
+      "cpu"
+      "metal"
+    ];
+in
+# nixpkgs-update: no auto update
+# mesh-llm's update script updates the release.
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "skippy";
+
+  __structuredAttrs = true;
+  # Skippy is released with MeshLLM, from the same source and tag.
+  inherit (mesh-llm) version src cargoDeps;
+
+  cargoBuildFlags = [
+    "--package"
+    "skippy-cli"
+    "--bin"
+    "skippy"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "skippy-cli"
+  ];
+  # Load the runtime from a bundle instead of linking llama.cpp statically.
+  buildFeatures = [ "dynamic-native-runtime" ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  # Found through pkg-config by aws-lc-sys.
+  buildInputs = [ aws-lc ];
+
+  # Drops upstream's sccache cargo config and uses nixpkgs' protoc.
+  inherit (mesh-llm) postPatch env;
+
+  # Some tests start servers on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/skippy ${
+      lib.escapeShellArgs (
+        lib.concatLists (
+          lib.mapAttrsToList (name: value: [
+            "--set-default"
+            name
+            value
+          ]) runtimeEnvironment
+        )
+        ++ lib.optionals (runtimePrograms != [ ]) [
+          "--prefix"
+          "PATH"
+          ":"
+          (lib.makeBinPath runtimePrograms)
+        ]
+      )
+    }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.tests = lib.optionalAttrs (!gpuRuntime) {
+    # Serves a model with the bundled runtime, offline, and completes a prompt.
+    serve =
+      runCommand "skippy-serve"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            curl
+            jq
+          ];
+          # The 1 MB model of the NixOS test.
+          model = fetchurl {
+            url = "https://huggingface.co/ggml-org/models-moved/resolve/499bc8821c6b12b4e53c5bffcb21ec206f212d81/tinyllamas/stories260K.gguf";
+            hash = "sha256-Jwy6G9UQn0LQM1D2BAYCRWBGTbFzwOOH2R8EJtO9JW0=";
+          };
+          __darwinAllowLocalNetworking = true;
+        }
+        ''
+          export HOME=$TMPDIR/home XDG_CACHE_HOME=$TMPDIR/cache
+          # Metal can't create a command queue in the Darwin sandbox; run on the
+          # CPU, as llama-cpp's tests do.
+          export GGML_METAL_DEVICES=0
+          skippy serve --model "$model" --bind-addr 127.0.0.1:19337 > serve.log 2>&1 &
+          pid=$!
+          trap '[ -e $out ] || cat serve.log' EXIT
+          for i in $(seq 240); do
+            curl -fsS http://127.0.0.1:19337/v1/models 2>/dev/null | grep -q '"id"' && break
+            kill -0 $pid || { echo "skippy exited before serving" >&2; exit 1; }
+            [ $i -lt 240 ] || { echo "skippy listed no model within 2 minutes" >&2; exit 1; }
+            sleep 0.5
+          done
+          id=$(curl -fsS http://127.0.0.1:19337/v1/models | jq -r '.data[0].id')
+          curl -fsS http://127.0.0.1:19337/v1/completions -H 'Content-Type: application/json' \
+            -d "{\"model\": \"$id\", \"prompt\": \"Once upon a time\", \"max_tokens\": 8}" \
+            | jq -e '.choices[0].text | length > 0'
+          kill -INT $pid
+          timeout 30 tail --pid=$pid -f /dev/null || { echo "skippy did not stop after SIGINT" >&2; exit 1; }
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Serve a language model locally behind OpenAI- and Anthropic-compatible APIs";
+    longDescription = ''
+      Skippy is the model-serving engine of MeshLLM, usable on its own: it
+      downloads models, sizes the context to the available memory and serves
+      one model on this machine. By default it bundles the Metal runtime on
+      macOS and the CPU runtime on Linux; GPU backends on Linux are enabled
+      with the nixpkgs settings `cudaSupport` (unfree) or `rocmSupport`, and
+      Vulkan with an overlay that sets `vulkanSupport = true` on
+      skippy-native-runtime.
+    '';
+    homepage = "https://github.com/Mesh-LLM/mesh-llm/tree/main/skippy";
+    inherit (mesh-llm.meta) changelog;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "skippy";
+    inherit (mesh-llm.meta) platforms badPlatforms;
+  };
+})
