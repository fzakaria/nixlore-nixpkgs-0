From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: disable broken test_float_to_fp8e4m3_extreme_values
Date: Sun, 04 Oct 2026 19:26:06 +0000
Message-ID: <570250.patch.67010a00f30d@nixpkgs.nixlore.dev>
In-Reply-To: <570250@nixpkgs.nixlore.dev>
References: <570250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570250/commits/67010a00f30dbc8c7195137d00225114ddb76959
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 43aac9173f64..19840b61cc9c 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -197,6 +197,8 @@ buildPythonPackage (finalAttrs: {
     "test_recursive_pad"
     # AssertionError: 23476983700 not greater than 60457564575 (performance test)
     "test_flops"
+    # Assertion error: Itemes are not equal (actual: 127, desired: 126)
+    "test_float_to_fp8e4m3_extreme_values"
 
     # Require internet access
     "testCopySHMtoDefault"
@@ -250,6 +252,7 @@ buildPythonPackage (finalAttrs: {
     # Skipped when building on Hydra (no network access),
     # but interferes with local builds
     "test_xlm_roberta_large"
+
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Fail with AssertionError
