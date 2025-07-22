From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.keras: skip failing tests
Date: Tue, 22 Jul 2025 22:49:28 +0000
Message-ID: <427588.patch.ea8ae9fea18b@nixpkgs.nixlore.dev>
In-Reply-To: <427588@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588/commits/ea8ae9fea18b21a967441868aa058031e2c6ff4b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keras-team/keras/issues/21629
---
 .../python-modules/keras/default.nix          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index bdfd593816ea..93f8a3a14784 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -93,6 +93,84 @@ buildPythonPackage rec {
 
     # TypeError: this __dict__ descriptor does not support '_DictWrapper' objects
     "test_reloading_default_saved_model"
+
+    # E       AssertionError:
+    # E       - float32
+    # E       + float64
+    "test_angle_bool"
+    "test_angle_int16"
+    "test_angle_int32"
+    "test_angle_int8"
+    "test_angle_uint16"
+    "test_angle_uint32"
+    "test_angle_uint8"
+    "test_bartlett_bfloat16"
+    "test_bartlett_bool"
+    "test_bartlett_float16"
+    "test_bartlett_float32"
+    "test_bartlett_float64"
+    "test_bartlett_int16"
+    "test_bartlett_int32"
+    "test_bartlett_int64"
+    "test_bartlett_int8"
+    "test_bartlett_none"
+    "test_bartlett_uint16"
+    "test_bartlett_uint32"
+    "test_bartlett_uint8"
+    "test_blackman_bfloat16"
+    "test_blackman_bool"
+    "test_blackman_float16"
+    "test_blackman_float32"
+    "test_blackman_float64"
+    "test_blackman_int16"
+    "test_blackman_int32"
+    "test_blackman_int64"
+    "test_blackman_int8"
+    "test_blackman_none"
+    "test_blackman_uint16"
+    "test_blackman_uint32"
+    "test_blackman_uint8"
+    "test_eye_none"
+    "test_hamming_bfloat16"
+    "test_hamming_bool"
+    "test_hamming_float16"
+    "test_hamming_float32"
+    "test_hamming_float64"
+    "test_hamming_int16"
+    "test_hamming_int32"
+    "test_hamming_int64"
+    "test_hamming_int8"
+    "test_hamming_none"
+    "test_hamming_uint16"
+    "test_hamming_uint32"
+    "test_hamming_uint8"
+    "test_hanning_bfloat16"
+    "test_hanning_bool"
+    "test_hanning_float16"
+    "test_hanning_float32"
+    "test_hanning_float64"
+    "test_hanning_int16"
+    "test_hanning_int32"
+    "test_hanning_int64"
+    "test_hanning_int8"
+    "test_hanning_none"
+    "test_hanning_uint16"
+    "test_hanning_uint32"
+    "test_hanning_uint8"
+    "test_identity_none"
+    "test_kaiser_bfloat16"
+    "test_kaiser_bool"
+    "test_kaiser_float16"
+    "test_kaiser_float32"
+    "test_kaiser_float64"
+    "test_kaiser_int16"
+    "test_kaiser_int32"
+    "test_kaiser_int64"
+    "test_kaiser_int8"
+    "test_kaiser_none"
+    "test_kaiser_uint16"
+    "test_kaiser_uint32"
+    "test_kaiser_uint8"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Hangs forever
