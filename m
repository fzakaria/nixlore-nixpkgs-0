From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ramalama: add smoke tests for all supported backends
Date: Thu, 27 Aug 2026 00:45:52 +0000
Message-ID: <556871.patch.62f6a99d4dac@nixpkgs.nixlore.dev>
In-Reply-To: <556871@nixpkgs.nixlore.dev>
References: <556871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556871/commits/62f6a99d4dace00e120fd50a1bae3b68b1528e72
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Podman is tested inside nixos vm only because there's no safe way to
test it on darwin (it requires starting a stateful podman machine).

Assisted-by: Codex gpt-5.6-sol xhigh
(cherry picked from commit df78b1d96b5f5c660d629717311c1182bcb4356d)
---
 pkgs/by-name/ra/ramalama/package.nix          |  22 +++
 pkgs/by-name/ra/ramalama/tests/common.nix     | 128 ++++++++++++++++++
 .../ra/ramalama/tests/llama-cpp-model.nix     |   8 ++
 .../ra/ramalama/tests/mlx-model-files.json    |  22 +++
 pkgs/by-name/ra/ramalama/tests/mlx.nix        |  50 +++++++
 .../by-name/ra/ramalama/tests/nocontainer.nix |  11 ++
 .../ra/ramalama/tests/podman-images.json      |  15 ++
 pkgs/by-name/ra/ramalama/tests/podman.nix     |  66 +++++++++
 .../ramalama/tests/update-mlx-model-files.sh  |  51 +++++++
 pkgs/by-name/ra/ramalama/update.sh            |  57 ++++++++
 10 files changed, 430 insertions(+)
 create mode 100644 pkgs/by-name/ra/ramalama/tests/common.nix
 create mode 100644 pkgs/by-name/ra/ramalama/tests/llama-cpp-model.nix
 create mode 100644 pkgs/by-name/ra/ramalama/tests/mlx-model-files.json
 create mode 100644 pkgs/by-name/ra/ramalama/tests/mlx.nix
 create mode 100644 pkgs/by-name/ra/ramalama/tests/nocontainer.nix
 create mode 100644 pkgs/by-name/ra/ramalama/tests/podman-images.json
 create mode 100644 pkgs/by-name/ra/ramalama/tests/podman.nix
 create mode 100755 pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh
 create mode 100755 pkgs/by-name/ra/ramalama/update.sh

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index fbe36825d1da..346851f02e89 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  callPackage,
   python3Packages,
   fetchFromGitHub,
   go-md2man,
@@ -80,10 +82,30 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   passthru = {
+    updateScript = ./update.sh;
+
     tests = {
+      nocontainer = callPackage ./tests/nocontainer.nix {
+        ramalama = finalAttrs.finalPackage;
+      };
+
       withoutPodman = ramalama.override {
         withPodman = false;
       };
+    }
+    //
+      lib.optionalAttrs
+        (
+          stdenv.hostPlatform.isDarwin
+          || (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64))
+        )
+        {
+          podman = callPackage ./tests/podman.nix { };
+        }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      mlx = callPackage ./tests/mlx.nix {
+        ramalama = finalAttrs.finalPackage;
+      };
     };
   };
 
diff --git a/pkgs/by-name/ra/ramalama/tests/common.nix b/pkgs/by-name/ra/ramalama/tests/common.nix
new file mode 100644
index 000000000000..ee2ec0115cc9
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/common.nix
@@ -0,0 +1,128 @@
+{
+  curl,
+  lib,
+  ramalama,
+  runCommand,
+  writableTmpDirAsHomeHook,
+  writeShellScriptBin,
+}:
+
+let
+  mkServeTestRunner =
+    {
+      model,
+      runtime ? "llama.cpp",
+      port,
+      host ? "127.0.0.1",
+      nocontainer ? false,
+      image ? null,
+      extraCheck ? "",
+    }:
+
+    let
+      ramalamaExe = lib.getExe ramalama;
+      modelArg = lib.escapeShellArg model;
+      serveOptions = lib.concatStringsSep " " (
+        [
+          # Models and container images are preloaded; serving must stay offline.
+          "--pull never"
+        ]
+        # Nix's macOS builders cannot initialize Metal.
+        ++ lib.optional nocontainer ''--runtime-args "--device none"''
+        ++ lib.optional (image != null) "--image ${image}"
+      );
+    in
+    writeShellScriptBin "ramalama-serve-test" ''
+      set -euo pipefail
+
+      test_store="''${TMPDIR:-/tmp}/store"
+      test_log="''${TMPDIR:-/tmp}/ramalama.log"
+      test_url="http://127.0.0.1:${toString port}"
+
+      ${ramalamaExe} \
+        --store "$test_store" \
+        pull \
+        ${modelArg}
+
+      ${ramalamaExe} ${lib.optionalString nocontainer "--nocontainer"} \
+        --runtime ${runtime} \
+        --store "$test_store" \
+        serve \
+        --host ${host} \
+        --port ${toString port} \
+        ${serveOptions} \
+        ${modelArg} \
+        >"$test_log" 2>&1 &
+      ramalama_pid=$!
+      trap 'kill "$ramalama_pid" 2>/dev/null || true' EXIT
+
+      ready=0
+      for _ in {1..120}; do
+        if ${lib.getExe curl} --fail --silent --max-time 2 "$test_url/health" >/dev/null 2>&1; then
+          ready=1
+          break
+        fi
+        kill -0 "$ramalama_pid" 2>/dev/null || break
+        sleep 1
+      done
+
+      if (( ! ready )); then
+        cat "$test_log"
+        exit 1
+      fi
+
+      ${extraCheck}
+
+      chat_response=$(
+        ${ramalamaExe} --runtime ${runtime} chat \
+          --url "$test_url/v1" \
+          --max-tokens 16 \
+          --temp 0 \
+          "Hello"
+      )
+
+      if [[ "''${chat_response,,}" != *hello* ]]; then
+        echo "chat response did not contain hello:" >&2
+        printf '%s\n' "$chat_response" >&2
+        exit 1
+      fi
+    '';
+in
+{
+  inherit mkServeTestRunner;
+
+  mkServeTest =
+    {
+      name,
+      model,
+      runtime ? "llama.cpp",
+      port,
+      setup ? "",
+      nocontainer ? false,
+    }:
+
+    runCommand name
+      {
+        nativeBuildInputs = [
+          writableTmpDirAsHomeHook
+        ];
+
+        __darwinAllowLocalNetworking = true;
+      }
+      ''
+        ${setup}
+
+        ${
+          mkServeTestRunner {
+            inherit
+              model
+              runtime
+              port
+              nocontainer
+              ;
+          }
+        }/bin/ramalama-serve-test
+
+        touch "$out"
+      '';
+}
diff --git a/pkgs/by-name/ra/ramalama/tests/llama-cpp-model.nix b/pkgs/by-name/ra/ramalama/tests/llama-cpp-model.nix
new file mode 100644
index 000000000000..5bb7058da0ab
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/llama-cpp-model.nix
@@ -0,0 +1,8 @@
+{ fetchurl }:
+
+"file://${
+  fetchurl {
+    url = "https://huggingface.co/bartowski/SmolLM2-135M-Instruct-GGUF/resolve/main/SmolLM2-135M-Instruct-Q4_K_M.gguf";
+    hash = "sha256-LoBAzq54Favg3LNUC5mV6qH6DSyp55fQpjWuRDPGjC0=";
+  }
+}"
diff --git a/pkgs/by-name/ra/ramalama/tests/mlx-model-files.json b/pkgs/by-name/ra/ramalama/tests/mlx-model-files.json
new file mode 100644
index 000000000000..5f0d2bf2aa27
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/mlx-model-files.json
@@ -0,0 +1,22 @@
+{
+  "repo": "mlx-community/SmolLM2-135M-Instruct-8bit",
+  "revision": "0f0d9b8218915bc34d401e1a340b8c049d300d5e",
+  "files": [
+    {
+      "name": "config.json",
+      "hash": "sha256-XakZBe/f3pBfVm121AMebKfEyyoB3E44EqcLhVGI/HM="
+    },
+    {
+      "name": "model.safetensors",
+      "hash": "sha256-7Facdx5WQkY2vpliWrqQMavFJaaKX0qxbWeOypb+8Sw="
+    },
+    {
+      "name": "tokenizer.json",
+      "hash": "sha256-fSfEk8cppm7O/INygLBdlIse1Q0TDuvb+RGxs2zzjtc="
+    },
+    {
+      "name": "tokenizer_config.json",
+      "hash": "sha256-on9ji9KDH1w96mVKdYOJMPKxH75VDE1OHV170HFXsu4="
+    }
+  ]
+}
diff --git a/pkgs/by-name/ra/ramalama/tests/mlx.nix b/pkgs/by-name/ra/ramalama/tests/mlx.nix
new file mode 100644
index 000000000000..95bdef58f324
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/mlx.nix
@@ -0,0 +1,50 @@
+{
+  callPackage,
+  fetchurl,
+  lib,
+  ramalama,
+}:
+
+let
+  modelData = builtins.fromJSON (builtins.readFile ./mlx-model-files.json);
+
+  modelFiles = map (file: {
+    inherit (file) name;
+    src = fetchurl {
+      url = "https://huggingface.co/${modelData.repo}/resolve/${modelData.revision}/${file.name}";
+      inherit (file) hash;
+    };
+  }) modelData.files;
+
+  refFile = builtins.toJSON {
+    version = "v1.0.1";
+    hash = modelData.revision;
+    path = "";
+    files = map (file: {
+      hash = file.name;
+      inherit (file) name;
+      type = if lib.hasSuffix ".safetensors" file.name then "safetensor" else "other";
+    }) modelData.files;
+  };
+in
+(callPackage ./common.nix { inherit ramalama; }).mkServeTest {
+  name = "ramalama-mlx-test";
+  runtime = "mlx";
+  port = 18081;
+  model = "hf://${modelData.repo}";
+
+  setup = ''
+    modelBase="$TMPDIR/store/store/huggingface/${modelData.repo}"
+    snapshot="$modelBase/snapshots/${modelData.revision}"
+    mkdir -p "$modelBase/blobs" "$modelBase/refs" "$snapshot"
+
+    ${lib.concatMapStrings (file: ''
+      ln -s ${file.src} "$modelBase/blobs/${file.name}"
+      ln -s "$modelBase/blobs/${file.name}" "$snapshot/${file.name}"
+    '') modelFiles}
+
+    cat >"$modelBase/refs/latest.json" <<'EOF'
+    ${refFile}
+    EOF
+  '';
+}
diff --git a/pkgs/by-name/ra/ramalama/tests/nocontainer.nix b/pkgs/by-name/ra/ramalama/tests/nocontainer.nix
new file mode 100644
index 000000000000..3b9949238e51
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/nocontainer.nix
@@ -0,0 +1,11 @@
+{
+  callPackage,
+  ramalama,
+}:
+
+(callPackage ./common.nix { inherit ramalama; }).mkServeTest {
+  name = "ramalama-nocontainer-test";
+  port = 18080;
+  model = callPackage ./llama-cpp-model.nix { };
+  nocontainer = true;
+}
diff --git a/pkgs/by-name/ra/ramalama/tests/podman-images.json b/pkgs/by-name/ra/ramalama/tests/podman-images.json
new file mode 100644
index 000000000000..f9fc27251a61
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/podman-images.json
@@ -0,0 +1,15 @@
+{
+  "imageName": "quay.io/ramalama/ramalama",
+  "imageTag": "0.22",
+  "imageDigest": "sha256:01f652adb2d7bed7c3eb960ee3fe1dc9b6addff003ed58932048cee01db78302",
+  "images": {
+    "x86_64-linux": {
+      "arch": "amd64",
+      "hash": "sha256-Llykx761YUa50nsckZELxNSbjeDxBElWWshT7KQd5pE="
+    },
+    "aarch64-linux": {
+      "arch": "arm64",
+      "hash": "sha256-9It9EuYxmZ2UThQYr9FD63C/uBVS1ufP7bnZeA9psqI="
+    }
+  }
+}
diff --git a/pkgs/by-name/ra/ramalama/tests/podman.nix b/pkgs/by-name/ra/ramalama/tests/podman.nix
new file mode 100644
index 000000000000..0e47d8a0131e
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/podman.nix
@@ -0,0 +1,66 @@
+{
+  callPackage,
+  dockerTools,
+  stdenv,
+  testers,
+}:
+
+let
+  imageInfo = builtins.fromJSON (builtins.readFile ./podman-images.json);
+
+  inherit (imageInfo) imageName imageTag;
+
+  system = if stdenv.hostPlatform.isDarwin then "aarch64-linux" else stdenv.hostPlatform.system;
+  imagePin = imageInfo.images.${system};
+
+  ramalamaImage = dockerTools.pullImage {
+    inherit imageName;
+    inherit (imageInfo) imageDigest;
+    inherit (imagePin) hash arch;
+    finalImageTag = imageTag;
+  };
+
+  port = 18082;
+in
+testers.runNixOSTest {
+  name = "ramalama-podman-test";
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      serveTestRunner = (pkgs.callPackage ./common.nix { }).mkServeTestRunner {
+        model = pkgs.callPackage ./llama-cpp-model.nix { };
+        inherit port;
+        host = "0.0.0.0";
+        image = "${imageName}:${imageTag}";
+        extraCheck = ''
+          podman ps --format '{{.Image}}' | grep -Fx ${imageName}:${imageTag}
+        '';
+      };
+    in
+    {
+      # Not strictly required on Linux, but on darwin case-insensitive file
+      # systems, libxt_mark.so may be renamed to libxt_mark.so~nix~case~hack~1
+      # which breaks netavark networking inside the machine. Workaround with
+      # nftables.
+      networking.nftables.enable = true;
+
+      virtualisation = {
+        cores = 2;
+        # Podman expands the pinned image under /var/lib/containers/storage.
+        diskSize = 10 * 1024;
+        podman.enable = true;
+      };
+
+      environment.systemPackages = [
+        serveTestRunner
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("podman load -i ${ramalamaImage}")
+
+    machine.succeed("ramalama-serve-test")
+  '';
+}
diff --git a/pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh b/pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh
new file mode 100755
index 000000000000..f703adf63b13
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh
@@ -0,0 +1,51 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
+metadata_file="$script_dir/mlx-model-files.json"
+
+repo="$(jq --raw-output '.repo' "$metadata_file")"
+model_json="$(curl --fail --silent --show-error "https://huggingface.co/api/models/$repo/revision/main")"
+resolved_revision="$(jq --raw-output '.sha' <<<"$model_json")"
+base_url="https://huggingface.co/$repo/resolve/$resolved_revision"
+
+files=$(
+    jq --raw-output '
+      .siblings[].rfilename
+      # Keep the test closure to files needed by MLX at runtime. Hugging Face
+      # repos often also contain docs, examples, or alternate model formats.
+      | select(
+          . == "config.json"
+          or . == "tokenizer.json"
+          or . == "tokenizer_config.json"
+          or (startswith("model") and endswith(".safetensors"))
+        )
+    ' <<<"$model_json"
+)
+
+files_json="$(mktemp)"
+trap 'rm -f "$files_json"' EXIT
+
+while IFS= read -r name; do
+    url="$base_url/$name"
+    hash32="$(nix-prefetch-url "$url")"
+    hash="$(nix hash convert --hash-algo sha256 --to sri "$hash32")"
+
+    jq --null-input \
+      --arg name "$name" \
+      --arg hash "$hash" \
+      '{name: $name, hash: $hash}' \
+      >>"$files_json"
+done <<<"$files"
+
+jq --slurp \
+  --arg revision "$resolved_revision" \
+  '. as $inputs
+  | $inputs[0]
+  | .revision = $revision
+  | .files = $inputs[1:]' \
+  "$metadata_file" \
+  "$files_json" \
+  >"$metadata_file.tmp"
+
+mv "$metadata_file.tmp" "$metadata_file"
diff --git a/pkgs/by-name/ra/ramalama/update.sh b/pkgs/by-name/ra/ramalama/update.sh
new file mode 100755
index 000000000000..a2932aec9c02
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/update.sh
@@ -0,0 +1,57 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq nix-prefetch-docker nix-update nixfmt
+
+set -euo pipefail
+
+cd "$(git rev-parse --show-toplevel)"
+
+podman_images="pkgs/by-name/ra/ramalama/tests/podman-images.json"
+
+if [[ $# -gt 0 ]]; then
+  nix-update --format --version "${1#v}" ramalama
+else
+  nix-update --format --use-github-releases ramalama
+fi
+
+version="$(nix-instantiate --eval -A ramalama.version | jq --raw-output .)"
+
+image_name="quay.io/ramalama/ramalama"
+image_tag="${version%.*}"
+
+prefetch_image() {
+  local arch="$1"
+  nix-prefetch-docker \
+    --json \
+    --quiet \
+    --arch "$arch" \
+    "$image_name" \
+    "$image_tag"
+}
+
+amd64_image="$(prefetch_image amd64)"
+arm64_image="$(prefetch_image arm64)"
+
+jq \
+  --null-input \
+  --arg imageName "$image_name" \
+  --arg imageTag "$image_tag" \
+  --argjson amd64 "$amd64_image" \
+  --argjson arm64 "$arm64_image" \
+  'if $amd64.imageDigest != $arm64.imageDigest then
+    error("image digest differs between architectures")
+  else {
+    imageName: $imageName,
+    imageTag: $imageTag,
+    imageDigest: $amd64.imageDigest,
+    images: {
+      "x86_64-linux": {
+        arch: "amd64",
+        hash: $amd64.hash
+      },
+      "aarch64-linux": {
+        arch: "arm64",
+        hash: $arm64.hash
+      }
+    }
+  } end' >"$podman_images.tmp"
+mv "$podman_images.tmp" "$podman_images"
