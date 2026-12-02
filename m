From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.compressed-tensors: disable broken test on aarch64-linux
Date: Wed, 02 Dec 2026 22:21:02 +0000
Message-ID: <596833.patch.a7bba50bce6f@nixpkgs.nixlore.dev>
In-Reply-To: <596833@nixpkgs.nixlore.dev>
References: <596833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596833/commits/a7bba50bce6f82b3f6d15fd71b72ef0a57058c83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c469d252fa537a85829bf8a903136ee85dd45ce)
---
 .../development/python-modules/compressed-tensors/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 5bac0c646b11..ab9ad3d0a387 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -158,6 +158,10 @@ buildPythonPackage (finalAttrs: {
 
     # UnboundLocalError: cannot access local variable 'a'...
     "tests/test_entrypoints/convert/test_convert_memory.py"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Failed to initialize cpuinfo
+    "tests/test_entrypoints/convert/converters/test_fp8block_dequantizer.py"
   ];
 
   meta = {
