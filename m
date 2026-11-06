From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.torchaudio: 2.11.0 -> 2.11.1
Date: Fri, 06 Nov 2026 23:52:22 +0000
Message-ID: <584207.patch.e93e123201e0@nixpkgs.nixlore.dev>
In-Reply-To: <584207@nixpkgs.nixlore.dev>
References: <584207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584207/commits/e93e123201e043e6dacf425969e816d429e2a347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/audio/compare/v2.11.0...v2.11.1

Changelog: https://github.com/pytorch/audio/releases/tag/v2.11.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/torchaudio/default.nix     | 32 +++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 1b359120e6b5..9378d0845f59 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -38,14 +38,14 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "torchaudio";
-  version = "2.11.0";
+  version = "2.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "audio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TncROn9wfn5HOaIvupS2/KD9JCgwfHyfnbZRc+SiqJ0=";
+    hash = "sha256-LAjAxHA1P5ZLI6SB8NeOW/8grkIwZa/O6nt1FQMkPHA=";
   };
 
   env = {
@@ -119,6 +119,34 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   disabledTestPaths = [
     # Require internet access
     "test/integration_tests"
+
+    # torch>=2.15 annotates `FunctionCtx.input_grad_buffers` with `tuple[Tensor | None, ...]`,
+    # which TorchScript cannot parse when scripting filters built on `autograd.Function`:
+    # RuntimeError: Expression of type dots cannot be used in a type expression
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_allpass"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_band_with_noise"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_band_without_noise"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bandpass_with_csg"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bandpass_without_csg"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bandreject"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bass"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_deemph"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_deemphasis"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_equalizer"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_filtfilt"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_highpass"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_lfilter"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_lowpass"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_measure_loudness"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_perf_biquad_filtering"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_riaa"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_rnnt_loss"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_treble"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat64::test_deemphasis"
+    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat64::test_filtfilt"
+    "test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat32::test_deemphasis"
+    "test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat32::test_rnnt_loss"
+    "test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat64::test_deemphasis"
   ];
 
   disabledTests = [
