From: "ZachDavies" <zdmalta@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openwakeword: init at 0.6.0
Date: Wed, 06 May 2026 14:36:57 +0000
Message-ID: <517328.patch.39a3eed3552b@nixpkgs.nixlore.dev>
In-Reply-To: <517328@nixpkgs.nixlore.dev>
References: <517328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517328/commits/39a3eed3552b0c96c9224145ee66b0d83fad3579
X-GitHub-Login: ZachDavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openwakeword/default.nix   | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/openwakeword/default.nix

diff --git a/pkgs/development/python-modules/openwakeword/default.nix b/pkgs/development/python-modules/openwakeword/default.nix
new file mode 100644
index 000000000000..6b8758a06840
--- /dev/null
+++ b/pkgs/development/python-modules/openwakeword/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  fetchurl,
+  setuptools,
+  numpy,
+  onnxruntime,
+  scipy,
+  tqdm,
+  requests,
+  scikit-learn,
+  python,
+}:
+
+let
+  base = "https://github.com/dscripka/openWakeWord/releases/download/v0.5.1";
+
+  fetchModel =
+    name: hash:
+    fetchurl {
+      url = "${base}/${name}";
+      inherit hash;
+    };
+
+  embeddingTflite = fetchModel "embedding_model.tflite" "sha256-wK6iHrhKTOkKCMhw2kG3pxc7RSaeajIHxx1nxA86Wdg=";
+  embeddingOnnx = fetchModel "embedding_model.onnx" "sha256-cNFkKQwdCV0dTuFJvF4AVDJQpzFrWfMdBWz/e9MHXB8=";
+  melspectrogramTflite = fetchModel "melspectrogram.tflite" "sha256-lvoK3MtujPlcsURlQJoaKJjuSpaoW7ntPH6w5ovxY+g=";
+  melspectrogramOnnx = fetchModel "melspectrogram.onnx" "sha256-uisOD4t7h1NposicsTNg/1O6xDbyiVzO2fR5+mXrF28=";
+  sileroVad = fetchModel "silero_vad.onnx" "sha256-o16/Uv085fFGmyo2FY26dhvEe5c+ozgrMYbKFbH1ryg=";
+in
+buildPythonPackage (finalAttrs: {
+  pname = "openwakeword";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-NoWNkPEYPjB0hVl6kSpOPDOEsU6pkj+D/q/658FWVWU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    onnxruntime
+    scipy
+    tqdm
+    requests
+    scikit-learn
+  ];
+
+  # tflite-runtime has no Python 3.13 wheels and isn't in nixpkgs.
+  # openwakeword falls back to onnxruntime when tflite-runtime is absent
+  pythonRemoveDeps = [ "tflite-runtime" ];
+
+  postInstall = ''
+    dest="$out/${python.sitePackages}/openwakeword/resources/models"
+    install -Dm644 ${embeddingTflite}      "$dest/embedding_model.tflite"
+    install -Dm644 ${embeddingOnnx}        "$dest/embedding_model.onnx"
+    install -Dm644 ${melspectrogramTflite} "$dest/melspectrogram.tflite"
+    install -Dm644 ${melspectrogramOnnx}   "$dest/melspectrogram.onnx"
+    install -Dm644 ${sileroVad}            "$dest/silero_vad.onnx"
+  '';
+
+  pythonImportsCheck = [
+    "openwakeword"
+    "openwakeword.model"
+  ];
+
+  # The upstream test suite depends on pytest-flake8, pytest-cov, and several
+  # other dev-only packages not included in this derivation. Additionally,
+  # functional tests require audio hardware or real microphone input and
+  # pre-downloaded model files, making them unsuitable for a sandboxed Nix
+  # build environment.
+  doCheck = false;
+
+  meta = {
+    description = "An open-source audio wake word detection library";
+    homepage = "https://github.com/dscripka/openWakeWord";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ZachDavies ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f24b0a29d716..289028acb9d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11841,6 +11841,8 @@ self: super: with self; {
     openvino-native = pkgs.openvino.override { python3Packages = self; };
   };
 
+  openwakeword = callPackage ../development/python-modules/openwakeword { };
+
   openwebifpy = callPackage ../development/python-modules/openwebifpy { };
 
   openwrt-luci-rpc = callPackage ../development/python-modules/openwrt-luci-rpc { };
