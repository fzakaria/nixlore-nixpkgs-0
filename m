From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] pyrefly: generate shell completions
Date: Mon, 16 Nov 2026 14:53:35 +0000
Message-ID: <589054.patch.5a6db8ba232b@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/5a6db8ba232bd18c9c69e0337beb7c6f2167f329
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrefly/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index dab1eb534659..29ee931f6960 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   bash,
   replaceVars,
   rustPlatform,
@@ -9,6 +10,7 @@
   pkg-config,
   rust-jemalloc-sys,
   zstd,
+  installShellFiles,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pyrefly";
@@ -25,7 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-PQ4O4gBDXouiKaBgH7RFrWSdM9gcBFBGJxcSA+n/BwI=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   buildInputs = [
     rust-jemalloc-sys
@@ -50,6 +55,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test::lsp::lsp_interaction::file_watcher::test_incremental_pattern_addition"
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pyrefly \
+      --bash <($out/bin/pyrefly completion --shell bash) \
+      --fish <($out/bin/pyrefly completion --shell fish) \
+      --zsh <($out/bin/pyrefly completion --shell zsh) \
+      --powershell <($out/bin/pyrefly completion --shell powershell)
+  '';
+
   # avoid autoupdates for *-dev.* tags
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=^([\\d.]+)$" ];
