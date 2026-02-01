From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rumdl: 0.1.2 -> 0.1.6
Date: Sun, 01 Feb 2026 02:52:58 +0000
Message-ID: <485818.patch.e5f0e7beb8d7@nixpkgs.nixlore.dev>
In-Reply-To: <485818@nixpkgs.nixlore.dev>
References: <485818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485818/commits/e5f0e7beb8d7f575f83e9c3f41d32dc92910f241
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rvben/rumdl/compare/v0.1.2...v0.1.6

Releases:
https://github.com/rvben/rumdl/releases/tag/v0.1.6
https://github.com/rvben/rumdl/releases/tag/v0.1.5
https://github.com/rvben/rumdl/releases/tag/v0.1.4
https://github.com/rvben/rumdl/releases/tag/v0.1.3

Shell completions were added in v0.1.6.

(cherry picked from commit 27958ff0f248d0128c3fef0698d4245ad796f369)
---
 pkgs/by-name/ru/rumdl/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 54e90b5a0490..37a2331ada8e 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -2,28 +2,34 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  installShellFiles,
   gitMinimal,
+  stdenvNoCC,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.1.2";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8K+jZL/yo7ur5WD+5+L+ZHhFkhYo83brgD6Gg1Xo6js=";
+    hash = "sha256-n8rGccgwf0ybttAsYt6OrmFz/aH3TOHksLZMc/AqSv0=";
   };
 
-  cargoHash = "sha256-dpHV5+DJLsjwvLkxtXOS7CYUNKXW57o0O541pO8vN5U=";
+  cargoHash = "sha256-haRjTd7cp0eJnK4CUUVsZZumZ+SVS+TaR1PpkdOoNb4=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   nativeCheckInputs = [
     gitMinimal
   ];
@@ -35,6 +41,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--profile smoke"
   ];
 
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd rumdl \
+      --bash <("$out/bin/rumdl" completions bash) \
+      --fish <("$out/bin/rumdl" completions fish) \
+      --zsh <("$out/bin/rumdl" completions zsh)
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
