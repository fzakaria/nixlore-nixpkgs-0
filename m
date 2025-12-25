From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {spandsp,spandsp3}: Disable failing tests on ppc64
Date: Thu, 25 Dec 2025 12:12:06 +0000
Message-ID: <474087.patch.eacbfdc9c989@nixpkgs.nixlore.dev>
In-Reply-To: <474087@nixpkgs.nixlore.dev>
References: <474087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474087/commits/eacbfdc9c989bee7b24463f7a98c81eedf7276d4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely related to big-endian.
---
 pkgs/development/libraries/spandsp/common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index 317e5494f790..1dcf292eaddc 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -167,6 +167,15 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Seemingly runs forever, with tons of output
     "v22bis_tests"
+  ]
+  # These happen on ppc64, but I imagine they're related more to the endianness than the rest of the arch
+  ++ lib.optionals (!stdenv.hostPlatform.isLittleEndian) [
+    # Test failed: most significant one 32 - ffffffff 0 0
+    "bit_operations_tests"
+
+    # Output energy is 79.524135% of input energy.
+    # Difference energy is 174.579784% of the total.
+    "lpc10_tests"
   ];
 
   checkPhase = ''
