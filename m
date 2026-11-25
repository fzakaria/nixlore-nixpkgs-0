From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.compressed-tensors: disable broken test on aarch64-linux
Date: Wed, 25 Nov 2026 21:40:38 +0000
Message-ID: <593310.patch.1c469d252fa5@nixpkgs.nixlore.dev>
In-Reply-To: <593310@nixpkgs.nixlore.dev>
References: <593310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593310/commits/1c469d252fa537a85829bf8a903136ee85dd45ce
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
