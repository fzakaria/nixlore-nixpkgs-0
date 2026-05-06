From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simbaplusplus: 0-unstable-2024-11-05 -> 0-unstable-2025-11-05
Date: Wed, 06 May 2026 14:32:52 +0000
Message-ID: <517327.patch.c18ab7a7f19e@nixpkgs.nixlore.dev>
In-Reply-To: <517327@nixpkgs.nixlore.dev>
References: <517327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517327/commits/c18ab7a7f19e81ee5f523a47c213e3b3b522a685
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simbaplusplus/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/si/simbaplusplus/package.nix b/pkgs/by-name/si/simbaplusplus/package.nix
index 3ab7db0559ba..60542f9d6485 100644
--- a/pkgs/by-name/si/simbaplusplus/package.nix
+++ b/pkgs/by-name/si/simbaplusplus/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   llvmPackages,
   z3,
@@ -11,23 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simbaplusplus";
-  version = "0-unstable-2024-11-05";
+  version = "0-unstable-2025-11-05";
 
   src = fetchFromGitHub {
     owner = "pgarba";
     repo = "SiMBA-";
-    rev = "a030a187df0b650718b2aab18ccebc1f810e18b4";
-    hash = "sha256-h2in203bwfb7ArhoBN0PoWM6DZtxI4jSGQuSTTaBJ7A=";
+    rev = "cbef1fc868d5de1b659ed317db9e0a1cecf6462b";
+    hash = "sha256-GISI66DuNA7KYJ/trdSdx3CkjdqXn9mQs+EwVxSlgoE=";
   };
 
-  patches = [
-    # CMakeLists: minimum cmake version 3.5
-    (fetchpatch {
-      url = "https://github.com/pgarba/SiMBA-/commit/0d5dcaf0a0e85e342141a9c525cc8a10934c2f9d.patch?full_index=1";
-      hash = "sha256-rL/jzq4eoJI6j1aEK8vg6b2uqGjxN6P+8vsC8oYTxng=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail ' ''${LLVM_TOOLS_BINARY_DIR}/llvm-config' " ${lib.getDev llvmPackages.libllvm}/bin/llvm-config" \
