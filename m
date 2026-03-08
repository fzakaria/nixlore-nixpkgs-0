From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaldi-native-fbank: init at 1.22.3
Date: Sun, 08 Mar 2026 22:31:28 +0000
Message-ID: <498056.patch.ee979d9ced99@nixpkgs.nixlore.dev>
In-Reply-To: <498056@nixpkgs.nixlore.dev>
References: <498056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498056/commits/ee979d9ced99bc2d7aae6bde0b07acaf84d4596e
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kaldi-native-fbank/default.nix            | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/kaldi-native-fbank/default.nix

diff --git a/pkgs/development/python-modules/kaldi-native-fbank/default.nix b/pkgs/development/python-modules/kaldi-native-fbank/default.nix
new file mode 100644
index 000000000000..3d1d2d78009a
--- /dev/null
+++ b/pkgs/development/python-modules/kaldi-native-fbank/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  setuptools,
+  pybind11,
+  kissfft,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "kaldi-native-fbank";
+  version = "1.22.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "csukuangfj";
+    repo = "kaldi-native-fbank";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wu4wM52T6NoQ1t5/iAyPtkEGnZki5P0jx0eYMFZMb5o=";
+  };
+
+  build-system = [
+    cmake
+    setuptools
+  ];
+
+  buildInputs = [ pybind11 ];
+
+  dontUseCmakeConfigure = true;
+
+  env.KALDI_NATIVE_FBANK_CMAKE_ARGS = lib.concatStringsSep " " [
+    "-DFETCHCONTENT_SOURCE_DIR_KISSFFT=${kissfft.src}"
+    "-DFETCHCONTENT_SOURCE_DIR_PYBIND11=${pybind11.src}"
+    "-DKALDI_NATIVE_FBANK_BUILD_TESTS=OFF"
+    "-DKALDI_NATIVE_FBANK_BUILD_PYTHON=ON"
+  ];
+
+  pythonImportsCheck = [ "kaldi_native_fbank" ];
+
+  meta = {
+    description = "Kaldi-compatible online fbank extractor without external dependencies";
+    homepage = "https://github.com/csukuangfj/kaldi-native-fbank";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lach ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71cde6210b1a..cc7d09532fa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8149,6 +8149,8 @@ self: super: with self; {
 
   kaldi-active-grammar = callPackage ../development/python-modules/kaldi-active-grammar { };
 
+  kaldi-native-fbank = callPackage ../development/python-modules/kaldi-native-fbank { };
+
   kaleido = callPackage ../development/python-modules/kaleido { };
 
   kalshi-python = callPackage ../development/python-modules/kalshi-python { };
