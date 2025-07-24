From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] rocmPackages.aotriton: correctness and build perf improvements
Date: Thu, 24 Jul 2025 02:19:42 +0000
Message-ID: <427944.patch.43911cb842c2@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944/commits/43911cb842c26a6244ecf7cf05e3e73936c83538
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/6/aotriton/default.nix           | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
index 26b22e61d8c1..99d0c1d46bda 100644
--- a/pkgs/development/rocm-modules/6/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/6/aotriton/default.nix
@@ -23,17 +23,21 @@ let
     "gfx90a"
     "gfx942"
     "gfx950"
+    # some gfx1100 kernels fail with error: branch size exceeds simm16
+    # but build proceeds and those ops will fallback so it's ok
     "gfx1100"
     "gfx1151"
     "gfx1150"
     "gfx1201"
     "gfx1200"
   ] gpuTargets;
-  supportedTargets' = lib.concatStringsSep ";" supportedTargets;
   anySupportedTargets = supportedTargets != [ ];
+  # Pick a single arbitrary target to speed up shim build when we can't support our target
+  supportedTargets' =
+    if anySupportedTargets then lib.concatStringsSep ";" supportedTargets else "gfx1200";
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "aotriton";
+  pname = "aotriton${lib.optionalString (!anySupportedTargets) "-shim"}";
   version = "0.10b";
 
   src = fetchFromGitHub {
@@ -132,13 +136,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "AOTRITON_NOIMAGE_MODE" (!anySupportedTargets))
     # Use preinstalled triton from our python's site-packages
     (lib.cmakeBool "AOTRITON_INHERIT_SYSTEM_SITE_TRITON" true)
+    # FP32 kernels are optional, turn them off to speed up builds and save space
+    # Perf sensitive code should be using BF16 or F16
+    (lib.cmakeBool "AOTRITON_ENABLE_FP32_INPUTS" false)
+    # Avoid kernels being skipped if build host is overloaded
+    (lib.cmakeFeature "AOTRITON_GPU_BUILD_TIMEOUT" "0")
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
-  ]
-  ++ lib.optionals anySupportedTargets [
     # Note: build will warn "AMDGPU_TARGETS was not set, and system GPU detection was unsuccsesful."
     # but this can safely be ignored, aotriton uses a different approach to pass targets
     (lib.cmakeFeature "AOTRITON_TARGET_ARCH" supportedTargets')
