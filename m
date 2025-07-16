From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.4.0 -> 0.7.0
Date: Wed, 16 Jul 2025 21:06:17 +0000
Message-ID: <425917.patch.254c81f7b143@nixpkgs.nixlore.dev>
In-Reply-To: <425917@nixpkgs.nixlore.dev>
References: <425917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425917/commits/254c81f7b143b923274abdf73fb5d0c846e3a69e
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 83dcd7b6dfe7..a2f5bee78c46 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -1,42 +1,55 @@
 {
+  stdenv,
   lib,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
   openssl,
-  versionCheckHook,
+  git,
+  installShellFiles,
 }:
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.4.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-rRe0JFEO5ixxrZYDL8kxXDOH0n7lqabkXNNaSlNnQDg=";
+    hash = "sha256-EPK7FX7mP6+nhYMs22zjAclZ9067lOo+BoBYckdnq/E=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-QIZ3V4NUo1VxJN3cwdQf3S0zwePnwdKKfch0jlIJacU=";
+  cargoHash = "sha256-69bvdxHdFnWYvCH0PW+KMZI5HDuarFndNlf75Iw5Dno=";
 
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
   ];
+
   buildInputs = [
     openssl
   ];
 
+  nativeCheckInputs = [
+    git
+  ];
+
   checkFlags = [
     "--skip=keeps_previous_response_id_between_tasks" # Requires network access
     "--skip=retries_on_early_close" # Requires network access
   ];
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd codex \
+      --bash <($out/bin/codex completion bash) \
+      --fish <($out/bin/codex completion fish) \
+      --zsh <($out/bin/codex completion zsh)
+  '';
 
   passthru = {
     updateScript = nix-update-script {
