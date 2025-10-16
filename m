From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] witness: switch to versionCheckHook
Date: Thu, 16 Oct 2025 18:46:40 +0000
Message-ID: <452678.patch.69baf2130dab@nixpkgs.nixlore.dev>
In-Reply-To: <452678@nixpkgs.nixlore.dev>
References: <452678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452678/commits/69baf2130dab51e4ee7089b74c39abc50be4d561
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witness/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wi/witness/package.nix b/pkgs/by-name/wi/witness/package.nix
index 01a474354757..ba7d7adbc6f5 100644
--- a/pkgs/by-name/wi/witness/package.nix
+++ b/pkgs/by-name/wi/witness/package.nix
@@ -4,13 +4,10 @@
   buildGoModule,
   fetchFromGitHub,
 
-  # testing
-  testers,
-  witness,
-
+  buildPackages,
   installShellFiles,
 
-  buildPackages,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -60,11 +57,11 @@ buildGoModule rec {
         --zsh <(${exe} completion zsh)
     '';
 
-  passthru.tests.version = testers.testVersion {
-    package = witness;
-    command = "witness version";
-    version = "v${version}";
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
 
   meta = {
     description = "Pluggable framework for software supply chain security. Witness prevents tampering of build materials and verifies the integrity of the build process from source to target";
