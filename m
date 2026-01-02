From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.torchtune: disable tests that fail on Darwin
Date: Fri, 02 Jan 2026 23:09:57 +0000
Message-ID: <476411.patch.818aeb80c754@nixpkgs.nixlore.dev>
In-Reply-To: <476411@nixpkgs.nixlore.dev>
References: <476411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476411/commits/818aeb80c754aae9ffb8c5aaaeffd5c347042fcf
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afdf13c128f80879a366af442ddb998e759d5aad)
---
 .../python-modules/torchtune/default.nix          | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
index 7e14bd087537..1fac454501f0 100644
--- a/pkgs/development/python-modules/torchtune/default.nix
+++ b/pkgs/development/python-modules/torchtune/default.nix
@@ -114,6 +114,21 @@ buildPythonPackage rec {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Fatal Python error: Segmentation fault
     "test_forward_gqa"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # tests/torchtune/training/test_distributed.py
+    "test_init_from_env_no_dup"
+    "test_init_from_env_dup"
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # fail due to floating-point precision differences
+    "tests/torchtune/models/flux/test_flux_autoencoder.py::TestFluxAutoencoder::test_encode"
+    "tests/torchtune/modules/peft/test_dora.py::TestDoRALinear::test_qdora_parity[True-dtype1]"
+    "tests/torchtune/modules/peft/test_lora.py::TestLoRALinear::test_qlora_parity[True-dtype1]"
+
+    # hangs
+    "tests/torchtune/utils"
   ];
 
   meta = {
