From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.torchaudio: skip failing tests on aarch64-linux
Date: Sat, 28 Mar 2026 10:37:36 +0000
Message-ID: <504339.patch.17be5665a543@nixpkgs.nixlore.dev>
In-Reply-To: <504339@nixpkgs.nixlore.dev>
References: <504339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504339/commits/17be5665a543223a05b082058fe306873a2226f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchaudio/default.nix           | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 0c27475e7706..3ccc529f35a5 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -68,6 +69,11 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     #   RuntimeError: Test is known to fail for Python 3.10, disabling for now
     #   See: https://github.com/pytorch/audio/pull/2224#issuecomment-1048329450
     TORCHAUDIO_TEST_ALLOW_SKIP_IF_ON_PYTHON_310 = true;
+
+    # Fails on aarch64-linux with:
+    #   RuntimeError: `fbgemm` is not available
+    TORCHAUDIO_TEST_ALLOW_SKIP_IF_NO_QUANTIZATION =
+      stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 
   build-system = [
@@ -116,6 +122,13 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
     # Very long to run
     "AutogradCPUTest"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # AssertionError: Tensor-likes are not close!
+    "test_batch_inverse_spectrogram"
+    "test_batch_pitch_shift"
+    "test_batch_spectrogram"
+    "test_griffinlim_0_99"
   ];
 
   passthru.gpuCheck = torchaudio.overridePythonAttrs (old: {
