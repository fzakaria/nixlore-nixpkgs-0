From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rocmPackages.rocm-bandwidth-test: remove updateScript
Date: Sun, 11 Oct 2026 10:34:00 +0000
Message-ID: <572764.patch.6b8548cc2dcb@nixpkgs.nixlore.dev>
In-Reply-To: <572764@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764/commits/6b8548cc2dcbe001d7dc5296f89e469d7f732dc4
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocm-bandwidth-test is currently pinned to version 6.3.3 and soon EOL
upstream. Remove the updateScript reference to save time reverting
package updates.
---
 pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
index 2f60c060b19d..f3f1b6709538 100644
--- a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
+++ b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  rocmUpdateScript,
   rocmPackages,
   cmake,
 }:
@@ -31,8 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ROCT_INC_DIR" "${rocmPackages.rocm-runtime}/include/libhsakmt")
   ];
 
-  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-
   meta = {
     description = "Bandwidth test for AMD GPUs supported by ROCm";
     homepage = "https://github.com/ROCm/rocm_bandwidth_test";
