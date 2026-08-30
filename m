From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moji: 0.7.0 -> 0.8.0
Date: Sun, 30 Aug 2026 14:00:53 +0000
Message-ID: <558045.patch.d91a9aac76a5@nixpkgs.nixlore.dev>
In-Reply-To: <558045@nixpkgs.nixlore.dev>
References: <558045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558045/commits/d91a9aac76a5d2409258c5c02195aa0846167e9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moji/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/moji/package.nix b/pkgs/by-name/mo/moji/package.nix
index 44363e54fce7..4ad4d2c9ac59 100644
--- a/pkgs/by-name/mo/moji/package.nix
+++ b/pkgs/by-name/mo/moji/package.nix
@@ -2,20 +2,21 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "moji";
-  version = "0.7.0";
+  version = "0.8.0";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Microck";
     repo = "moji";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qt5eNxXm30QMmryolfRObogMQwtxXuI3ylIRy+YEaho=";
+    hash = "sha256-Of9Os3h7cvJIf3dfj4aD1TX9/4SGsuY4Hjm2Kh4c1rY=";
   };
 
   vendorHash = "sha256-cCCwL7bqn+23YeLMiDEyCv+Gcu0xw068DgJDgaMb2tY=";
@@ -37,14 +38,23 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/microck/moji/internal/app.Version=${finalAttrs.version}"
     "-X github.com/microck/moji/internal/app.ReleaseMarker=moji-release-version:${finalAttrs.version}:moji-marker-end"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Find and download fonts from the terminal";
     homepage = "https://github.com/Microck/moji";
+    changelog = "https://github.com/Microck/moji/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yarn ];
     mainProgram = "moji";
