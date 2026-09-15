From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multica-cli: modernize
Date: Tue, 15 Sep 2026 02:18:42 +0000
Message-ID: <563415.patch.89c0d1d96f6c@nixpkgs.nixlore.dev>
In-Reply-To: <563415@nixpkgs.nixlore.dev>
References: <563415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563415/commits/89c0d1d96f6ce51e0b1d259942f3056ed9334c8e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mu/multica-cli/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mu/multica-cli/package.nix b/pkgs/by-name/mu/multica-cli/package.nix
index 477f5440c070..666a23d1ea69 100644
--- a/pkgs/by-name/mu/multica-cli/package.nix
+++ b/pkgs/by-name/mu/multica-cli/package.nix
@@ -3,10 +3,12 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   pname = "multica-cli";
   version = "0.4.43";
@@ -14,11 +16,11 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "multica-ai";
     repo = "multica";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-M/Zc9Bc/IKK2Dwc9TbNGz3OCDARmQQOXRTLPYw9iLZs=";
   };
 
-  sourceRoot = "${src.name}/server";
+  sourceRoot = "${finalAttrs.src.name}/server";
 
   vendorHash = "sha256-a3khoppmpS5o+ZJqWjcFwLKpUSXfTG9P5/4lLdBr+tY=";
 
@@ -28,8 +30,7 @@ buildGoModule rec {
 
   ldflags = [
     "-s"
-    "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
     "-X main.commit=nixpkg"
     "-X main.date=1970-01-01T00:00:00Z"
   ];
@@ -43,12 +44,15 @@ buildGoModule rec {
       --fish <($out/bin/multica completion fish)
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "CLI for the Multica managed agents platform";
     homepage = "https://github.com/multica-ai/multica";
-    changelog = "https://github.com/multica-ai/multica/releases/tag/v${version}";
+    changelog = "https://github.com/multica-ai/multica/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ akosseres ];
     mainProgram = "multica";
   };
-}
+})
