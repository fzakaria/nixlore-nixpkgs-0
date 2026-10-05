From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.toktok-rs: init at 0.3.0
Date: Mon, 05 Oct 2026 21:11:18 +0000
Message-ID: <570629.patch.611241bd82c9@nixpkgs.nixlore.dev>
In-Reply-To: <570629@nixpkgs.nixlore.dev>
References: <570629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570629/commits/611241bd82c9ca352885b26f581ab333b79f0638
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exact BPE tokenizer for OpenAI encodings with a Rust core;
dependency of hindsight.

https://github.com/vectorize-io/toktok

Assisted-by: Claude Opus 5.5
---
 .../python-modules/toktok-rs/default.nix      | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/toktok-rs/default.nix

diff --git a/pkgs/development/python-modules/toktok-rs/default.nix b/pkgs/development/python-modules/toktok-rs/default.nix
new file mode 100644
index 000000000000..6ecf7da78d10
--- /dev/null
+++ b/pkgs/development/python-modules/toktok-rs/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+  nix-update-script,
+
+  # optional-dependencies
+  numpy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "toktok-rs";
+  version = "0.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vectorize-io";
+    repo = "toktok";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cS04wh+Jh5/3ieGoif9R/1EKoQuWqIJtn39Mw0vIoiE=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-2MXam95XcTOqBgaVZep/ewmqhV/vq3kMLBGj/4PogSc=";
+  };
+
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  optional-dependencies = {
+    numpy = [ numpy ];
+  };
+
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Compares against tiktoken, which downloads its BPE files at runtime
+    "tests/test_parity.py"
+  ];
+
+  disabledTests = [
+    # Timing-based (CPU/wall ratio)
+    "test_counting_actually_runs_in_parallel"
+  ];
+
+  pythonImportsCheck = [ "toktok" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, exact BPE tokenizer for OpenAI encodings, with a Rust core";
+    longDescription = ''
+      toktok is a Rust port of quicktok, producing token ids identical to
+      OpenAI's tiktoken for the cl100k, o200k and o200k_harmony encodings,
+      with the vocabulary tables compiled into the extension module so
+      nothing is downloaded at import time.
+    '';
+    homepage = "https://github.com/vectorize-io/toktok";
+    changelog = "https://github.com/vectorize-io/toktok/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ brudel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..bfa8a696f3b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21004,6 +21004,8 @@ self: super: with self; {
 
   tokentrim = callPackage ../development/python-modules/tokentrim { };
 
+  toktok-rs = callPackage ../development/python-modules/toktok-rs { };
+
   tololib = callPackage ../development/python-modules/tololib { };
 
   toml = callPackage ../development/python-modules/toml { };
