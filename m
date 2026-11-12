From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform-docs: modernize
Date: Thu, 12 Nov 2026 15:48:43 +0000
Message-ID: <587247.patch.5d130020dbd1@nixpkgs.nixlore.dev>
In-Reply-To: <587247@nixpkgs.nixlore.dev>
References: <587247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587247/commits/5d130020dbd1daa29d88f76e106c5bc81bf16d1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add meta.changelog
- Migrate from testers.testVersion to versionCheckHook
- Enable __structuredAttrs
---
 pkgs/by-name/te/terraform-docs/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/terraform-docs/package.nix b/pkgs/by-name/te/terraform-docs/package.nix
index a2e1653986d1..fd5a0e88189a 100644
--- a/pkgs/by-name/te/terraform-docs/package.nix
+++ b/pkgs/by-name/te/terraform-docs/package.nix
@@ -4,13 +4,15 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  testers,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "terraform-docs";
   version = "0.25.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "terraform-docs";
     repo = "terraform-docs";
@@ -38,15 +40,14 @@ buildGoModule (finalAttrs: {
     installShellCompletion terraform-docs.{bash,fish,zsh}
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    version = "v${finalAttrs.version}";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Utility to generate documentation from Terraform modules in various output formats";
     mainProgram = "terraform-docs";
     homepage = "https://github.com/terraform-docs/terraform-docs/";
+    changelog = "https://github.com/terraform-docs/terraform-docs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       zimbatm
