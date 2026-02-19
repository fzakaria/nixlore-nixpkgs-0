From: "Jasper Orschulko" <jasper@fancydomain.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt: 0.97.0 -> 0.99.3
Date: Thu, 19 Feb 2026 12:20:09 +0000
Message-ID: <492080.patch.3a7eda5f17d0@nixpkgs.nixlore.dev>
In-Reply-To: <492080@nixpkgs.nixlore.dev>
References: <492080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492080/commits/3a7eda5f17d02fa6c281e68705b787e634015972
X-GitHub-Login: Jasper-Ben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump version to 0.99.3
- Add nix-update-script
- Fix build failing by excluding sub packages
---
 pkgs/by-name/te/terragrunt/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 9b3b3a016568..bdc5e4179cbf 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -4,16 +4,18 @@
   fetchFromGitHub,
   versionCheckHook,
   mockgen,
+  nix-update-script,
 }:
+
 buildGo125Module (finalAttrs: {
   pname = "terragrunt";
-  version = "0.97.0";
+  version = "0.99.3";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LJGc85oCDEW/z9I4Mcr9Pyv9MLqqN4Zu/nJK1LTD9mk=";
+    hash = "sha256-ueiGJHd9IcqG7tv7O8+x9TOd1+MnNObKnGLkUw3pdb4=";
   };
 
   nativeBuildInputs = [
@@ -26,9 +28,10 @@ buildGo125Module (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-BXFtw7+f9Isnk6EB3U4eLlho5B3rTnofmWBDbbbroUs=";
+  vendorHash = "sha256-4j6qrYtIHkgQGHvWUt/+Mvwdzwnnkg2GAsQB1qgeJmw=";
 
   doCheck = false;
+  subPackages = [ "." ];
 
   ldflags = [
     "-s"
@@ -42,6 +45,8 @@ buildGo125Module (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://terragrunt.gruntwork.io";
     changelog = "https://github.com/gruntwork-io/terragrunt/releases/tag/v${finalAttrs.version}";
