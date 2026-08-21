From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.chatterbox-tts: init at 0.1.3-unstable-2026-07-21
Date: Fri, 21 Aug 2026 02:33:08 +0000
Message-ID: <554903.patch.654fa768cb94@nixpkgs.nixlore.dev>
In-Reply-To: <554903@nixpkgs.nixlore.dev>
References: <554903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554903/commits/654fa768cb94c64186612fff927e27ed1353823d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chatterbox-tts/default.nix | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/chatterbox-tts/default.nix

diff --git a/pkgs/development/python-modules/chatterbox-tts/default.nix b/pkgs/development/python-modules/chatterbox-tts/default.nix
new file mode 100644
index 000000000000..49bb66875cbb
--- /dev/null
+++ b/pkgs/development/python-modules/chatterbox-tts/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  conformer,
+  diffusers,
+  fetchFromGitHub,
+  gradio,
+  librosa,
+  numpy,
+  omegaconf,
+  pykakasi,
+  pyloudnorm,
+  resemble-perth,
+  s3tokenizer,
+  safetensors,
+  setuptools,
+  spacy-pkuseg,
+  torch,
+  torchaudio,
+  transformers,
+}:
+
+buildPythonPackage {
+  pname = "chatterbox-tts";
+  version = "0.1.3-unstable-2026-07-21";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "resemble-ai";
+    repo = "chatterbox";
+    rev = "5de7a54aa4e5e2baadb0182dde554908b48b85c2";
+    hash = "sha256-5PFf2dDiAw5QiNTzqJmvPom2gMQTs12ibIrDbZ9KtKU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "diffusers"
+    "gradio"
+    "librosa"
+    "safetensors"
+    "torch"
+    "torchaudio"
+    "transformers"
+  ];
+
+  dependencies = [
+    conformer
+    diffusers
+    gradio
+    librosa
+    numpy
+    omegaconf
+    pykakasi
+    pyloudnorm
+    resemble-perth
+    s3tokenizer
+    safetensors
+    spacy-pkuseg
+    torch
+    torchaudio
+    transformers
+  ];
+
+  postFixup = ''
+    export NUMBA_CACHE_DIR=$TMPDIR
+  '';
+
+  pythonImportsCheck = [ "chatterbox" ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Open Source TTS and Voice Conversion by Resemble AI";
+    homepage = "https://github.com/resemble-ai/chatterbox";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a96b630b1a0..b162d55dff5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3050,6 +3050,8 @@ self: super: with self; {
 
   chatlas = callPackage ../development/python-modules/chatlas { };
 
+  chatterbox-tts = callPackage ../development/python-modules/chatterbox-tts { };
+
   check-manifest = callPackage ../development/python-modules/check-manifest { };
 
   checkdmarc = callPackage ../development/python-modules/checkdmarc { };
