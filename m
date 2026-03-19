From: "Joel Pepper" <pepper@bronze-deer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: add shell completion files
Date: Thu, 19 Mar 2026 21:10:33 +0000
Message-ID: <501416.patch.2a75d0d8f312@nixpkgs.nixlore.dev>
In-Reply-To: <501416@nixpkgs.nixlore.dev>
References: <501416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501416/commits/2a75d0d8f312b955971e28d426dd6df13365a288
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcluster/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index d8766e1674eb..d6bc77105e74 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildGoModule,
   fetchFromGitHub,
@@ -6,6 +7,8 @@
   nix-update-script,
   testers,
   vcluster,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -21,6 +24,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  nativeBuildInputs = [
+    installShellFiles
+    # vcluster crashes, even on generating the completion script, if home is not writeable
+    writableTmpDirAsHomeHook
+  ];
+
   subPackages = [ "cmd/vclusterctl" ];
 
   ldflags = [
@@ -41,6 +50,13 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd vcluster \
+      --bash <($out/bin/vcluster completion bash) \
+      --fish <($out/bin/vcluster completion fish) \
+      --zsh <($out/bin/vcluster completion zsh)
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = vcluster;
     command = "HOME=$(mktemp -d) vcluster --version";
