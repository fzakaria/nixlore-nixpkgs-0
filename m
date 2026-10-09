From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.hip-common: modernize
Date: Fri, 09 Oct 2026 05:37:51 +0000
Message-ID: <572004.patch.e0652bd3f6d2@nixpkgs.nixlore.dev>
In-Reply-To: <572004@nixpkgs.nixlore.dev>
References: <572004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572004/commits/e0652bd3f6d21a338f6762c7c90590551b16dc69
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/rocm-modules/hip-common/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/rocm-modules/hip-common/default.nix b/pkgs/development/rocm-modules/hip-common/default.nix
index 7d74fa315b9a..cee444ed326f 100644
--- a/pkgs/development/rocm-modules/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/hip-common/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rocmUpdateScript,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hip";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   dontBuild = true;
 
@@ -38,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ Heterogeneous-Compute Interface for Portability";
     homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/hip";
+    changelog = "https://github.com/ROCm/rocm-systems/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lovesegfault ];
     teams = [ lib.teams.rocm ];
