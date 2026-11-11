From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hawkeye: 6.5.1 -> 7.3.0
Date: Wed, 11 Nov 2026 05:03:28 +0000
Message-ID: <586559.patch.7069102d5f98@nixpkgs.nixlore.dev>
In-Reply-To: <586559@nixpkgs.nixlore.dev>
References: <586559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586559/commits/7069102d5f9818c056910611c4e1108af1a60936
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fast/hawkeye/blob/v7.3.0/CHANGELOG.md
Diff: https://github.com/fast/hawkeye/compare/v6.5.1...v7.3.0

Assisted-by: Crush (copilot/gemini-4-carbon)
---
 pkgs/by-name/ha/hawkeye/package.nix | 30 ++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ha/hawkeye/package.nix b/pkgs/by-name/ha/hawkeye/package.nix
index 88f067e4f623..091b570ebbc9 100644
--- a/pkgs/by-name/ha/hawkeye/package.nix
+++ b/pkgs/by-name/ha/hawkeye/package.nix
@@ -1,30 +1,42 @@
 {
   lib,
-  rustPackages,
+  rustPlatform,
   fetchFromGitHub,
-  pkg-config,
+  gitMinimal,
+  versionCheckHook,
 }:
 
-rustPackages.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hawkeye";
-  version = "6.5.1";
+  version = "7.3.0";
 
   src = fetchFromGitHub {
     owner = "fast";
     repo = "hawkeye";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TBWPpfSr5ONr7HzEzPr3TbQo3fl4Szj/7cl3NafyYms=";
+    hash = "sha256-gI22g+cm3sOEoB/wWcDI9tSZZfuTg56Vp6eiGz3yX40=";
   };
 
-  cargoHash = "sha256-5fUNyNYm0p44Xs4mK+nhrsUrA3LJkaO8gZrmXyRqiSo=";
+  cargoHash = "sha256-eRiEeRHcqAw0FB2sRiUIlzI0Z5Rzgnv8PtFHAan53Ks=";
 
-  nativeBuildInputs = [
-    pkg-config
+  cargoBuildFlags = [ "--package=hawkeye" ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  logLevel = "warn";
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
   ];
+  doInstallCheck = true;
 
   meta = {
     homepage = "https://github.com/fast/hawkeye";
-    description = "Simple license header checker and formatter, in multiple distribution forms";
+    changelog = "https://github.com/fast/hawkeye/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "License header checker and formatter";
     license = lib.licenses.asl20;
     mainProgram = "hawkeye";
     maintainers = with lib.maintainers; [ matthiasbeyer ];
