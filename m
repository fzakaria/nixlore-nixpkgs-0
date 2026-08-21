From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.s3tokenizer: init at 0.3.0
Date: Fri, 21 Aug 2026 02:33:07 +0000
Message-ID: <554903.patch.257ceeab2427@nixpkgs.nixlore.dev>
In-Reply-To: <554903@nixpkgs.nixlore.dev>
References: <554903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554903/commits/257ceeab24274d496b88b11d2cd27b29c9232adf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/s3tokenizer/default.nix    | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/s3tokenizer/default.nix

diff --git a/pkgs/development/python-modules/s3tokenizer/default.nix b/pkgs/development/python-modules/s3tokenizer/default.nix
new file mode 100644
index 000000000000..74e6c8c0f84f
--- /dev/null
+++ b/pkgs/development/python-modules/s3tokenizer/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  einops,
+  fetchFromGitHub,
+  numpy,
+  onnx,
+  setuptools,
+  torch,
+  torchaudio,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "s3tokenizer";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xingchensong";
+    repo = "S3Tokenizer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iwOghxMhIS1b+esweiVNj3a0Y1eIxxATuBSqFzN/t3A=";
+  };
+
+  # Do not go over slow modelscope mirror
+  postPatch = ''
+    substituteInPlace s3tokenizer/__init__.py \
+      --replace-fail "https://www.modelscope.cn/models/iic/cosyvoice-300m/" "https://huggingface.co/FunAudioLLM/CosyVoice-300M/" \
+      --replace-fail "https://www.modelscope.cn/models/iic/CosyVoice2-0.5B/" "https://huggingface.co/FunAudioLLM/CosyVoice2-0.5B/" \
+      --replace-fail "https://www.modelscope.cn/models/FunAudioLLM/Fun-CosyVoice3-0.5B-2512/" "https://huggingface.co/FunAudioLLM/Fun-CosyVoice3-0.5B-2512/"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRemoveDeps = [
+    "pre-commit"
+  ];
+
+  dependencies = [
+    einops
+    numpy
+    onnx
+    torch
+    torchaudio
+    tqdm
+  ];
+
+  # requires downloading 4 model snapshots each ~500MB
+  doCheck = false;
+
+  pythonImportsCheck = [ "s3tokenizer" ];
+
+  meta = {
+    description = "Reverse Engineering of Supervised Semantic Speech Tokenizer (S3Tokenizer) proposed in CosyVoice";
+    homepage = "https://github.com/xingchensong/S3Tokenizer";
+    changelog = "https://github.com/xingchensong/S3Tokenizer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39f9705e5994..9a96b630b1a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18388,6 +18388,8 @@ self: super: with self; {
 
   s3fs = callPackage ../development/python-modules/s3fs { };
 
+  s3tokenizer = callPackage ../development/python-modules/s3tokenizer { };
+
   s3transfer = callPackage ../development/python-modules/s3transfer { };
 
   sabctools = callPackage ../development/python-modules/sabctools { };
