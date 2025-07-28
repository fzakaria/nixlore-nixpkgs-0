From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] private-gpt: drop
Date: Mon, 28 Jul 2025 17:11:48 +0000
Message-ID: <429137.patch.220fd95d2a8a@nixpkgs.nixlore.dev>
In-Reply-To: <429137@nixpkgs.nixlore.dev>
References: <429137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429137/commits/220fd95d2a8ad171fe02d3c18a811ffc96e692f2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reason: lack of maintenance upstream and building issues all the time.
---
 pkgs/by-name/pr/private-gpt/package.nix       |  22 ----
 .../python-modules/private-gpt/default.nix    | 112 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 4 files changed, 1 insertion(+), 136 deletions(-)
 delete mode 100644 pkgs/by-name/pr/private-gpt/package.nix
 delete mode 100644 pkgs/development/python-modules/private-gpt/default.nix

diff --git a/pkgs/by-name/pr/private-gpt/package.nix b/pkgs/by-name/pr/private-gpt/package.nix
deleted file mode 100644
index 419772ec32cf..000000000000
--- a/pkgs/by-name/pr/private-gpt/package.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  python3Packages,
-  makeBinaryWrapper,
-}:
-
-python3Packages.toPythonApplication (
-  python3Packages.private-gpt.overrideAttrs (oldAttrs: {
-    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ makeBinaryWrapper ];
-
-    passthru = (oldAttrs.passthru or { }) // {
-      cl100k_base = {
-        inherit (python3Packages.private-gpt.cl100k_base) tiktoken;
-      };
-    };
-
-    postInstall = ''
-      makeWrapper ${python3Packages.python.interpreter} $out/bin/private-gpt \
-        --prefix PYTHONPATH : "$PYTHONPATH" \
-        --add-flags "-m private_gpt"
-    '';
-  })
-)
diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
deleted file mode 100644
index bd41b8e6062e..000000000000
--- a/pkgs/development/python-modules/private-gpt/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchurl,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
-  cryptography,
-  docx2txt,
-  fastapi,
-  injector,
-  llama-index-core,
-  llama-index-readers-file,
-  python-multipart,
-  pyyaml,
-  transformers,
-  watchdog,
-
-  # optional-dependencies
-  python,
-  huggingface-hub,
-  gradio,
-
-  # tests
-  nixosTests,
-}:
-
-buildPythonPackage rec {
-  pname = "private-gpt";
-  version = "0.6.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "zylon-ai";
-    repo = "private-gpt";
-    tag = "v${version}";
-    hash = "sha256-IYTysU3W/NrtBuLe3ZJkztVSK+gzjkGIg0qcBYzB3bs=";
-  };
-
-  build-system = [ poetry-core ];
-
-  pythonRelaxDeps = [
-    "cryptography"
-    "docx2txt"
-    "fastapi"
-    "llama-index-core"
-    "llama-index-readers-file"
-    "python-multipart"
-    "watchdog"
-  ];
-
-  dependencies = [
-    cryptography
-    docx2txt
-    fastapi
-    injector
-    llama-index-core
-    llama-index-readers-file
-    python-multipart
-    pyyaml
-    transformers
-    watchdog
-  ]
-  ++ lib.flatten (builtins.attrValues optional-dependencies);
-
-  # This is needed for running the tests and the service in offline mode,
-  # See related issue at https://github.com/zylon-ai/private-gpt/issues/1870
-  passthru.cl100k_base.tiktoken = fetchurl {
-    url = "https://openaipublic.blob.core.windows.net/encodings/cl100k_base.tiktoken";
-    hash = "sha256-Ijkht27pm96ZW3/3OFE+7xAPtR0YyTWXoRO8/+hlsqc=";
-  };
-
-  optional-dependencies = with python.pkgs; {
-    embeddings-huggingface = [
-      huggingface-hub
-      llama-index-embeddings-huggingface
-    ];
-    embeddings-ollama = [ llama-index-embeddings-ollama ];
-    embeddings-openai = [ llama-index-embeddings-openai ];
-    embeddings-sagemaker = [ boto3 ];
-    llms-ollama = [ llama-index-llms-ollama ];
-    llms-openai = [ llama-index-llms-openai ];
-    llms-openai-like = [ llama-index-llms-openai-like ];
-    llms-sagemaker = [ boto3 ];
-    ui = [ gradio ];
-    vector-stores-chroma = [ llama-index-vector-stores-chroma ];
-    vector-stores-postgres = [ llama-index-vector-stores-postgres ];
-    vector-stores-qdrant = [ llama-index-vector-stores-qdrant ];
-  };
-
-  postInstall = ''
-    cp settings*.yaml $out/${python.sitePackages}/private_gpt/
-  '';
-
-  pythonImportsCheck = [ "private_gpt" ];
-
-  passthru.tests = {
-    inherit (nixosTests) private-gpt;
-  };
-
-  meta = {
-    changelog = "https://github.com/zylon-ai/private-gpt/blob/${src.rev}/CHANGELOG.md";
-    description = "Interact with your documents using the power of GPT, 100% privately, no data leaks";
-    homepage = "https://github.com/zylon-ai/private-gpt";
-    license = lib.licenses.asl20;
-    mainProgram = "private-gpt";
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 95fa87207a0b..0b2cc3eb6bc0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1666,6 +1666,7 @@ mapAliases {
   premake3 = throw "'premake3' has been removed since it is unmaintained. Consider using 'premake' instead"; # Added 2025-05-10
   prismlauncher-qt5 = throw "'prismlauncher-qt5' has been removed from nixpkgs. Please use 'prismlauncher'"; # Added 2024-04-20
   prismlauncher-qt5-unwrapped = throw "'prismlauncher-qt5-unwrapped' has been removed from nixpkgs. Please use 'prismlauncher-unwrapped'"; # Added 2024-04-20
+  private-gpt = throw "'private-gpt' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2025-07-28
   probe-rs = probe-rs-tools; # Added 2024-05-23
   probe-run = throw "probe-run is deprecated upstream.  Use probe-rs instead."; # Added 2024-05-23
   prometheus-dmarc-exporter = dmarc-metrics-exporter; # added 2022-05-31
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8bdc1f41af74..fe70504c7f68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11932,8 +11932,6 @@ self: super: with self; {
 
   prison = callPackage ../development/python-modules/prison { };
 
-  private-gpt = callPackage ../development/python-modules/private-gpt { };
-
   process-tests = callPackage ../development/python-modules/process-tests { };
 
   procmon-parser = callPackage ../development/python-modules/procmon-parser { };
