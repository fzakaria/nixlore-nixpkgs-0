From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocm-bandwidth-test: modernize
Date: Sun, 04 Oct 2026 16:55:12 +0000
Message-ID: <570217.patch.f5cdc4740c88@nixpkgs.nixlore.dev>
In-Reply-To: <570217@nixpkgs.nixlore.dev>
References: <570217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570217/commits/f5cdc4740c881c0ff90229dd8e1444e53682fabf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../rocm-modules/rocm-bandwidth-test/default.nix     | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
index 3f1df9c06b91..2f60c060b19d 100644
--- a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
+++ b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  rocmUpdateScript,
   rocmPackages,
   cmake,
 }:
@@ -13,10 +14,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm_bandwidth_test";
-    rev = "rocm-${finalAttrs.version}";
+    tag = "rocm-${finalAttrs.version}";
     hash = "sha256-dHyfYpRB13wUvim152nZ61McZOQ1zUZFx4dUo2vVqZM=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
   ];
@@ -24,13 +28,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ rocmPackages.rocm-runtime ];
 
   cmakeFlags = [
-    "-DROCT_INC_DIR=${rocmPackages.rocm-runtime}/include/libhsakmt"
+    (lib.cmakeFeature "ROCT_INC_DIR" "${rocmPackages.rocm-runtime}/include/libhsakmt")
   ];
 
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
   meta = {
     description = "Bandwidth test for AMD GPUs supported by ROCm";
     homepage = "https://github.com/ROCm/rocm_bandwidth_test";
+    changelog = "https://github.com/ROCm/rocm_bandwidth_test/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    mainProgram = "rocm-bandwidth-test";
     maintainers = with lib.maintainers; [ fangpen ];
     teams = [ lib.teams.rocm ];
     platforms = [ "x86_64-linux" ];
