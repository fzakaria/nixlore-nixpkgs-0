From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.torchao: disable failing test on x86_64-darwin
Date: Fri, 02 Jan 2026 23:09:59 +0000
Message-ID: <476411.patch.794f6592bb36@nixpkgs.nixlore.dev>
In-Reply-To: <476411@nixpkgs.nixlore.dev>
References: <476411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476411/commits/794f6592bb3662e2700da60ffa87745f85de84ad
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd81525292dfa6fb5646285e17edc552402295ff)
---
 pkgs/development/python-modules/torchao/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index f0f8311f8077..3bb3bdce12d8 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -203,6 +203,9 @@ buildPythonPackage rec {
     "test_int8_weight_only_quant_with_freeze_0_cpu"
     "test_int8_weight_only_quant_with_freeze_1_cpu"
     "test_int8_weight_only_quant_with_freeze_2_cpu"
+
+    # Illegal instruction in subclass_4bit.py::dequantize
+    "test_subclass_slice"
   ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
