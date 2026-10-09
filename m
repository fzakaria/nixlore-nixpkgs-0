From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.mscclpp: modernize
Date: Fri, 09 Oct 2026 05:25:32 +0000
Message-ID: <572001.patch.f60b948dcf91@nixpkgs.nixlore.dev>
In-Reply-To: <572001@nixpkgs.nixlore.dev>
References: <572001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572001/commits/f60b948dcf919ad4173335b627bb270cfabd2494
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../rocm-modules/mscclpp/default.nix          | 41 +++++++++++++------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/rocm-modules/mscclpp/default.nix b/pkgs/development/rocm-modules/mscclpp/default.nix
index 58a0066a48ab..b3d5bfa24c42 100644
--- a/pkgs/development/rocm-modules/mscclpp/default.nix
+++ b/pkgs/development/rocm-modules/mscclpp/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchFromGitHub,
   stdenv,
   cmake,
@@ -6,40 +7,54 @@
   numactl,
   nlohmann_json,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mscclpp";
-  version = "unstable-2024-12-13";
+  version = "0.5.2-unstable-2024-12-13";
+
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "mscclpp";
     rev = "ee75caf365a27b9ab7521cfdda220b55429e5c37";
     hash = "sha256-/mi9T9T6OIVtJWN3YoEe9az/86rz7BrX537lqaEh3ig=";
   };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
   ];
+
   buildInputs = [
     clr
     numactl
   ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "gfx90a gfx941 gfx942" "gfx908 gfx90a gfx942 gfx1030 gfx1100"
   '';
+
   cmakeFlags = [
-    "-DMSCCLPP_BYPASS_GPU_CHECK=ON"
-    "-DMSCCLPP_USE_ROCM=ON"
-    "-DMSCCLPP_BUILD_TESTS=OFF"
-    "-DGPU_TARGETS=gfx908;gfx90a;gfx942;gfx1030;gfx1100"
-    "-DAMDGPU_TARGETS=gfx908;gfx90a;gfx942;gfx1030;gfx1100"
-    "-DMSCCLPP_BUILD_APPS_NCCL=ON"
-    "-DMSCCLPP_BUILD_PYTHON_BINDINGS=OFF"
-    "-DFETCHCONTENT_QUIET=OFF"
-    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
-    "-DFETCHCONTENT_SOURCE_DIR_JSON=${nlohmann_json.src}"
+    (lib.cmakeBool "MSCCLPP_BYPASS_GPU_CHECK" true)
+    (lib.cmakeBool "MSCCLPP_USE_ROCM" true)
+    (lib.cmakeBool "MSCCLPP_BUILD_TESTS" false)
+    (lib.cmakeFeature "GPU_TARGETS" "gfx908;gfx90a;gfx942;gfx1030;gfx1100")
+    (lib.cmakeFeature "AMDGPU_TARGETS" "gfx908;gfx90a;gfx942;gfx1030;gfx1100")
+    (lib.cmakeBool "MSCCLPP_BUILD_APPS_NCCL" true)
+    (lib.cmakeBool "MSCCLPP_BUILD_PYTHON_BINDINGS" false)
+    (lib.cmakeBool "FETCHCONTENT_QUIET" false)
+    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
   ];
+
   env.ROCM_PATH = clr;
+
   meta = {
+    description = "GPU-driven communication stack for scalable AI applications";
     homepage = "https://github.com/microsoft/mscclpp";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
   };
-}
+})
