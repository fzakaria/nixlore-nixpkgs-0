From: "Robin Voetter" <robin@voetter.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rocmPackages.rocprofiler-register: remove GPU_TARGETS
Date: Sun, 05 Apr 2026 01:07:01 +0000
Message-ID: <506820.patch.7520f4a03e94@nixpkgs.nixlore.dev>
In-Reply-To: <506820@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820/commits/7520f4a03e94d64973f3848157a2bd1857d41fd7
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package only contains host code and so is not built for any specific GPU,
so it does not need GPU_TARGETS. This should reduce rebuilds needed for supporting
different combinations of gpuTargets across rocmPackages.
---
 pkgs/development/rocm-modules/rocprofiler-register/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
index fda008f16ab6..ed86ebd612b4 100644
--- a/pkgs/development/rocm-modules/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
@@ -9,9 +9,7 @@
   rocmUpdateScript,
   cmake,
   clang,
-  clr,
   python3Packages,
-  gpuTargets ? clr.gpuTargets,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pandas
   ];
   cmakeFlags = [
-    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
     "-DBUILD_TEST=OFF"
     "-DROCPROFILER_BUILD_TESTS=0"
     "-DROCPROFILER_BUILD_SAMPLES=0"
