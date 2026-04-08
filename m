From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tinygrad: skip failing tests on aarch64-linux
Date: Wed, 08 Apr 2026 10:46:29 +0000
Message-ID: <507855.patch.f81cee4d94d4@nixpkgs.nixlore.dev>
In-Reply-To: <507855@nixpkgs.nixlore.dev>
References: <507855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507855/commits/f81cee4d94d491578858597c1621722649d703f1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 556db2a11b83..e6f805449778 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -247,6 +247,12 @@ buildPythonPackage (finalAttrs: {
     "test_float_cast_to_unsigned_underflow"
     "test_int8"
     "test_int8_to_uint16_negative"
+
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_conv2d_fused_half"
+    "test_conv2d_half"
+    "test_gemm_fp16"
+    "test_softmax_dtype"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Flaky (pass when running a smaller set of tests: tests/unit/*, but not within the full test suite)
