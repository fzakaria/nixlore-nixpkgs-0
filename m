From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cilium-cli: use versionCheckHook
Date: Sun, 17 Aug 2025 01:10:46 +0000
Message-ID: <434354.patch.058d28e7828c@nixpkgs.nixlore.dev>
In-Reply-To: <434354@nixpkgs.nixlore.dev>
References: <434354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434354/commits/058d28e7828c170cf6d39f43b947520401fdc2e7
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cilium-cli/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
index cc524015a07b..3df294e647b9 100644
--- a/pkgs/by-name/ci/cilium-cli/package.nix
+++ b/pkgs/by-name/ci/cilium-cli/package.nix
@@ -1,10 +1,9 @@
 {
   lib,
   buildGoModule,
-  cilium-cli,
   fetchFromGitHub,
   installShellFiles,
-  testers,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -41,11 +40,9 @@ buildGoModule rec {
       --zsh <($out/bin/cilium completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = cilium-cli;
-    command = "cilium version --client";
-    version = "${version}";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckScript = "${placeholder "out"}/bin/cilium version --client";
+  doInstallCheck = true;
 
   meta = {
     description = "CLI to install, manage & troubleshoot Kubernetes clusters running Cilium";
