From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aliae: 1.5.0 -> 1.6.0
Date: Wed, 28 Oct 2026 07:04:18 +0000
Message-ID: <579949.patch.dbc62c8045e8@nixpkgs.nixlore.dev>
In-Reply-To: <579949@nixpkgs.nixlore.dev>
References: <579949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579949/commits/dbc62c8045e89936e7b866bc43466411b1e96a50
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream requires Go >=1.27, switched to `buildGo127Module`
Added `versionCheckHook`
Refactored `installShellCompletion` for completion to work for cross builds
---
 pkgs/by-name/al/aliae/package.nix | 33 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/al/aliae/package.nix b/pkgs/by-name/al/aliae/package.nix
index 52a65f9c0d6f..705aec9f8be9 100644
--- a/pkgs/by-name/al/aliae/package.nix
+++ b/pkgs/by-name/al/aliae/package.nix
@@ -1,23 +1,25 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
+  buildPackages,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "aliae";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = "aliae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TuiH0fA7QfzP7JRpb35ySWA68ZhrDJP8CxpPn9jlbL4=";
+    hash = "sha256-DaEkrwm6iMuC9ZJhrpd5SR3ZlwxBqxrwQSWqBlviC94=";
   };
 
-  vendorHash = "sha256-G/lypFD5GGI1SkiJV8RT7qkAqh8RNHznFlPUpRbqsUg=";
+  vendorHash = "sha256-mEHdwZmWS/F+vUyA3Dc1pMH95OxfN1leKayB6u5vRGQ=";
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
@@ -37,12 +39,21 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     mv $out/bin/{src,aliae}
   ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd aliae \
-      --bash <($out/bin/aliae completion bash) \
-      --fish <($out/bin/aliae completion fish) \
-      --zsh <($out/bin/aliae completion zsh)
-  '';
+  + lib.optionalString (stdenv.buildPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd aliae \
+        --bash <(${emulator} $out/bin/aliae completion bash) \
+        --fish <(${emulator} $out/bin/aliae completion fish) \
+        --zsh <(${emulator} $out/bin/aliae completion zsh)
+    ''
+  );
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
 
   meta = {
     description = "Cross shell and platform alias management";
