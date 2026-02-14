From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kluctl: cleanup
Date: Sat, 14 Feb 2026 18:43:15 +0000
Message-ID: <490467.patch.96f08060792e@nixpkgs.nixlore.dev>
In-Reply-To: <490467@nixpkgs.nixlore.dev>
References: <490467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490467/commits/96f08060792effcb5f678035234df12daaa44131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kluctl/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/kl/kluctl/package.nix b/pkgs/by-name/kl/kluctl/package.nix
index 4f901e00ba24..02562387103f 100644
--- a/pkgs/by-name/kl/kluctl/package.nix
+++ b/pkgs/by-name/kl/kluctl/package.nix
@@ -5,9 +5,9 @@
   buildPackages,
   fetchFromGitHub,
   installShellFiles,
-  testers,
   makeWrapper,
   python310,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -27,22 +27,16 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X main.version=v${finalAttrs.version}"
   ];
 
-  # Depends on docker
-  doCheck = false;
-
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    version = "v${finalAttrs.version}";
-  };
+  # Depends on docker
+  doCheck = false;
 
   postInstall =
     let
@@ -59,6 +53,11 @@ buildGoModule (finalAttrs: {
         --zsh  <(${emulator} $out/bin/kluctl completion zsh)
     '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "Missing glue to put together large Kubernetes deployments";
     mainProgram = "kluctl";
