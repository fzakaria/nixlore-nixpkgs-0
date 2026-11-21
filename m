From: "Giovanni d'Amelio" <gio@damelio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] little_boxes: 1.12.1 -> 1.14.0
Date: Sat, 21 Nov 2026 03:10:36 +0000
Message-ID: <591135.patch.57d2a5fdf4ba@nixpkgs.nixlore.dev>
In-Reply-To: <591135@nixpkgs.nixlore.dev>
References: <591135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591135/commits/57d2a5fdf4ba4d9f8ef74a4ac2ea12c73d7ac00f
X-GitHub-Login: giodamelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/little_boxes/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
index d3cfd6f718a1..7356f4a70119 100644
--- a/pkgs/by-name/li/little_boxes/package.nix
+++ b/pkgs/by-name/li/little_boxes/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
@@ -8,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "little_boxes";
-  version = "1.12.1";
+  version = "1.14.0";
 
   __structuredAttrs = true;
 
@@ -16,21 +17,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "giodamelio";
     repo = "little_boxes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ejFo+BYoXf889G/iLuKITwY3ephkEMS6nLtfi3PozHQ=";
+    hash = "sha256-JQrCKXN0yf9hQIbrdqmDFJs2f7tkxEWHqfqEisOinEc=";
   };
 
   cargoVendorDir = "vendor";
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
-    extrasPath=$(ls -d $releaseDir/build/little_boxes-*/out/)
-
-    installManPage $extrasPath/little_boxes.1
-    installShellCompletion --bash $extrasPath/little_boxes.bash
-    installShellCompletion --fish $extrasPath/little_boxes.fish
-    installShellCompletion --zsh $extrasPath/_little_boxes
-    installShellCompletion --nushell $extrasPath/little_boxes.nu
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/little_boxes man > little_boxes.1
+    installManPage little_boxes.1
+    installShellCompletion --cmd little_boxes \
+      --bash <($out/bin/little_boxes completions bash) \
+      --fish <($out/bin/little_boxes completions fish) \
+      --zsh <($out/bin/little_boxes completions zsh) \
+      --nushell <($out/bin/little_boxes completions nushell)
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
