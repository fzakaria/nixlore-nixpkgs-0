From: "Carl Sverre" <82591+carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snouty: 0.5.0 -> 0.8.0
Date: Thu, 15 Oct 2026 16:44:53 +0000
Message-ID: <574524.patch.c3934678efde@nixpkgs.nixlore.dev>
In-Reply-To: <574524@nixpkgs.nixlore.dev>
References: <574524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574524/commits/c3934678efde13fd44e545f26563a593830c778b
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/antithesishq/snouty/releases/tag/v0.8.0

The build script no longer writes the shell completions, so the package
gets them from `snouty completions`. The `snouty doctor` tests need
Docker Compose, and the `vcs.*` launch tests need git.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sn/snouty/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 2f9609b9b534..51695f795123 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
@@ -7,22 +8,24 @@
   openssl,
   writableTmpDirAsHomeHook,
   podman,
+  docker-compose,
+  gitMinimal,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snouty";
-  version = "0.5.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "antithesishq";
     repo = "snouty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zO+2UFu/KD2dtE2AkUVv5A1EBFMsSTl8gP18bCxquI8=";
+    hash = "sha256-RUSYb5og2onduZ/FkSQn4PvcOYb6sm2HPKt14Is1K0g=";
   };
 
-  cargoHash = "sha256-fWdzaqyFT2ZFTy5AsejDgEm3E55syLKbYz5DW9Ra2PQ=";
+  cargoHash = "sha256-x7BHcMkbt9130T5Wwv/ujtp8+3cw9RcOroCafQZwFlQ=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -35,10 +38,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.OPENSSL_NO_VENDOR = true;
 
-  postInstall = ''
-    installShellCompletion \
-      $releaseDir/build/snouty-*/out/snouty.{bash,fish} \
-      --zsh $releaseDir/build/snouty-*/out/_snouty
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd snouty \
+      --bash <($out/bin/snouty completions bash) \
+      --fish <($out/bin/snouty completions fish) \
+      --zsh <($out/bin/snouty completions zsh)
   '';
 
   useNextest = true;
@@ -46,6 +50,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     podman
+    docker-compose
+    gitMinimal
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
