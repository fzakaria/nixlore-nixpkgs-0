From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/36] rocmPackages.hipfort: 7.2.4 -> 10.1.0
Date: Wed, 14 Oct 2026 04:44:06 +0000
Message-ID: <573885.patch.1d3f1d09472a@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/1d3f1d09472a594cef66174c9fb989afe7e45156
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hipfort keeps the three-component rocm-X.Y.Z tag scheme (rocm-10.1.0), so
it is not derived from the therock-X.Y monorepo tags like the rest of the set.

hipfort 10.x dropped the bin/ wrapper scripts (hipfc, mymcpu) entirely and
is now a pure Fortran interface library, so the obsolete bin/ postPatch and
meta.mainProgram are removed.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/hipfort/default.nix          | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/rocm-modules/hipfort/default.nix b/pkgs/development/rocm-modules/hipfort/default.nix
index 72519db7b045..c8430de356c8 100644
--- a/pkgs/development/rocm-modules/hipfort/default.nix
+++ b/pkgs/development/rocm-modules/hipfort/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfort";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "hipfort";
     tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-XaB4jauCN41tgD1YHHA2td/yckwfMBemBe/iL0SCxQo=";
+    hash = "sha256-/Q/wVXkJJjDSsqVRSdtMPyOw72SRDawxnyv4BY0be8g=";
   };
 
   __structuredAttrs = true;
@@ -42,20 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
   ];
 
-  postPatch = ''
-    patchShebangs bin
-
-    substituteInPlace bin/hipfc bin/mymcpu \
-      --replace-fail "/bin/cat" "cat"
-
-    substituteInPlace bin/CMakeLists.txt \
-      --replace-fail "/bin/mkdir" "mkdir" \
-      --replace-fail "/bin/cp" "cp" \
-      --replace-fail "/bin/sed" "sed" \
-      --replace-fail "/bin/chmod" "chmod" \
-      --replace-fail "/bin/ln" "ln"
-  '';
-
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
 
   meta = {
@@ -63,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ROCm/hipfort";
     changelog = "https://github.com/ROCm/hipfort/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit; # mitx11
-    mainProgram = "hipfc";
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
