From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.resemble-perth: init at 1.0.1-unstable-2025-12-22
Date: Fri, 21 Aug 2026 02:33:06 +0000
Message-ID: <554903.patch.520c4c83d8a3@nixpkgs.nixlore.dev>
In-Reply-To: <554903@nixpkgs.nixlore.dev>
References: <554903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554903/commits/520c4c83d8a3a85fb47f34159105dcda1d3e38ec
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/resemble-perth/default.nix | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/resemble-perth/default.nix

diff --git a/pkgs/development/python-modules/resemble-perth/default.nix b/pkgs/development/python-modules/resemble-perth/default.nix
new file mode 100644
index 000000000000..4cd681f25157
--- /dev/null
+++ b/pkgs/development/python-modules/resemble-perth/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  librosa,
+  matplotlib,
+  numpy,
+  pydub,
+  pytestCheckHook,
+  pyyaml,
+  soundfile,
+  torch,
+  torchaudio,
+  uv-build,
+}:
+
+buildPythonPackage {
+  pname = "resemble-perth";
+  version = "1.0.1-unstable-2025-12-22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "resemble-ai";
+    repo = "Perth";
+    rev = "ce86c49d029f42272c1902eccb675556b9ed2330";
+    hash = "sha256-sVsuzdguQyWYHl1QgpkbqpQIlwM4GTRNcfudkt7ajb0=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  # see https://github.com/resemble-ai/Perth/pull/15
+  pythonRemoveDeps = [
+    "bitstring"
+    "bitstring"
+    "matplotlib"
+    "matplotlib"
+    "pandas"
+    "pandas"
+    "pillow"
+    "praat-parselmouth"
+    "pyloudnorm"
+    "pyloudnorm"
+    "pyrubberband"
+    "pywavelets"
+    "scikit-learn"
+    "sox"
+    "tabulate"
+    "tensorboard"
+    "tqdm"
+  ];
+
+  dependencies = [
+    librosa
+    numpy
+    pydub
+    pyyaml
+    soundfile
+    torch
+    torchaudio
+  ];
+
+  preInstallCheck = ''
+    export NUMBA_CACHE_DIR=$TMPDIR
+  '';
+
+  pythonImportsCheck = [ "perth" ];
+
+  nativeCheckInputs = [
+    matplotlib
+    pytestCheckHook
+  ];
+
+  pytestFlags = [ "./tests" ];
+
+  meta = {
+    description = "Audio Watermarking and Detection Library";
+    homepage = "https://github.com/resemble-ai/Perth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 294293ceb57e..39f9705e5994 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18007,6 +18007,8 @@ self: super: with self; {
 
   resampy = callPackage ../development/python-modules/resampy { };
 
+  resemble-perth = callPackage ../development/python-modules/resemble-perth { };
+
   resend = callPackage ../development/python-modules/resend { };
 
   resize-right = callPackage ../development/python-modules/resize-right { };
