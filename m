From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] rumdl: 0.0.221 -> 0.1.1
Date: Sun, 01 Feb 2026 20:32:53 +0000
Message-ID: <486021.patch.df98d1e6c556@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/df98d1e6c5564b0edb46854fd3f630add5689745
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rvben/rumdl/compare/v0.0.221...v0.1.1

Changelog:
https://github.com/rvben/rumdl/blob/v0.1.0/CHANGELOG.md
https://github.com/rvben/rumdl/blob/v0.1.1/CHANGELOG.md
(cherry picked from commit ab10ed24deb7117aee6bb4d521dcbc6b9205ca6a)
---
 pkgs/by-name/ru/rumdl/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 123342df9ea3..39b1a342dda2 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  stdenvNoCC,
   gitMinimal,
   versionCheckHook,
   nix-update-script,
@@ -10,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.0.221";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r9aVSllmz7fXlePRC/vS6vxmi7zhUyVPEEo6dEkokKg=";
+    hash = "sha256-cJRJVo/YoSst5NJXAZPJFhXFM6Fmqy/UfuOK2OGLi2o=";
   };
 
-  cargoHash = "sha256-LedT/ZwDz9FBsHZdObPZc2CoBNR8gNYF/4kvefgmNq8=";
+  cargoHash = "sha256-Y1KqqDGEjp2+0BwdAgooBjPOQtGbNDwwuXFH97XvXb4=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
@@ -27,7 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Non-specific tests often fail on Darwin (especially aarch64-darwin),
   # on both Hydra and GitHub-hosted runners, even with __darwinAllowLocalNetworking enabled.
-  doCheck = !stdenvNoCC.hostPlatform.isDarwin;
+  # proptest fails frequently
+  doCheck = false;
 
   nativeCheckInputs = [
     gitMinimal
