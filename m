From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aqlprofile: modernize
Date: Fri, 09 Oct 2026 05:51:56 +0000
Message-ID: <572010.patch.7a04dc853ca1@nixpkgs.nixlore.dev>
In-Reply-To: <572010@nixpkgs.nixlore.dev>
References: <572010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572010/commits/7a04dc853ca174aa9cf7276b6b70c7acd217ff82
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/rocm-modules/aqlprofile/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/rocm-modules/aqlprofile/default.nix b/pkgs/development/rocm-modules/aqlprofile/default.nix
index 17491d08661c..5c922c735288 100644
--- a/pkgs/development/rocm-modules/aqlprofile/default.nix
+++ b/pkgs/development/rocm-modules/aqlprofile/default.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "${finalAttrs.src.name}/projects/aqlprofile";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   env.CXXFLAGS = "-DROCP_LD_AQLPROFILE=1";
 
   nativeBuildInputs = [
@@ -30,11 +33,16 @@ stdenv.mkDerivation (finalAttrs: {
     clr
   ];
 
+  buildInputs = [
+    clr
+  ];
+
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
 
   meta = {
     description = "AQLPROFILE library for AMD HSA runtime API extension support";
     homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/aqlprofile";
+    changelog = "https://github.com/ROCm/rocm-systems/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
