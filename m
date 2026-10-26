From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deploy-rs: 0-unstable-2026-10-07 -> 1.0.0
Date: Mon, 26 Oct 2026 23:42:29 +0000
Message-ID: <579439.patch.d08c184bfb6e@nixpkgs.nixlore.dev>
In-Reply-To: <579439@nixpkgs.nixlore.dev>
References: <579439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579439/commits/d08c184bfb6ebd55d07bbaf9ffb9742da2700cdc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/serokell/deploy-rs/blob/v1.0.0/CHANGELOG.md
Diff: https://github.com/serokell/deploy-rs/compare/45ba3f8c5cb28396fff71671806e2550b464ac86...v1.0.0

Co-authored-by: teutat3s <10206665+teutat3s@users.noreply.github.com>
(cherry picked from commit d3b1e49693679a75533d402f4e07e6aa4e22420f)
---
 pkgs/by-name/de/deploy-rs/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
index 3d9fb0e19e98..69a2b4e1837a 100644
--- a/pkgs/by-name/de/deploy-rs/package.nix
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -5,29 +5,30 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deploy-rs";
-  version = "0-unstable-2026-10-07";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "serokell";
     repo = "deploy-rs";
-    rev = "45ba3f8c5cb28396fff71671806e2550b464ac86";
-    hash = "sha256-TQiEqCAQ4bWppfeRGX4O3lwopsgsd2OvcOHTEQRRwEQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i5dTwfPglZYE1zpg2IvBq+n0wDxMdrLwgHuRxZmO6Tw=";
   };
 
-  cargoHash = "sha256-ONGMdmkKGPJ+6KF2hkZQBefkug/C5ZEqPidKR6OkCbU=";
+  cargoHash = "sha256-bgx2aKAYtq/8A2fa8xlhSjh2Jd6Pas5rUF+IiYEoxXQ=";
 
   # Tests use the FSEvents API on macOS, which the darwin sandbox blocks by default
   sandboxProfile = ''
     (allow mach-lookup (global-name "com.apple.FSEvents"))
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Multi-profile Nix-flake deploy tool";
     homepage = "https://github.com/serokell/deploy-rs";
+    changelog = "https://github.com/serokell/deploy-rs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       teutat3s
@@ -35,4 +36,4 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "deploy";
   };
-}
+})
