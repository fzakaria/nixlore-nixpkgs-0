From: "Chandler Swift" <chandler+pearson@chandlerswift.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_terragrunt:_1.1.3_=E2=86=92_1.2.1?=
Date: Wed, 28 Oct 2026 19:53:15 +0000
Message-ID: <580211.patch.5e27c4e2a8f5@nixpkgs.nixlore.dev>
In-Reply-To: <580211@nixpkgs.nixlore.dev>
References: <580211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580211/commits/5e27c4e2a8f5eda3c4645f7ad9d57152fd781643
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terragrunt has, since August, required go 1.27:

https://github.com/gruntwork-io/terragrunt/pull/6736/changes/55bb2c478ea733e9bc170d29a520e84e97f1f96b

nixpkgs' default is still go 1.26:

https://github.com/NixOS/nixpkgs/blob/9a4e9184a201f4ee0b9c4a57b293c15980edfbb8/pkgs/top-level/all-packages.nix#L6617

So the go version is overridden in order to fix that.
---
 pkgs/by-name/te/terragrunt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index f1869b4e387e..5fd5a76ebcd9 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -1,19 +1,19 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
   mockgen,
 }:
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "terragrunt";
-  version = "1.1.3";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JovTD88P/9IUX1y1AG/NhkIRRPCa0eAwJSx5qfg+4Ck=";
+    hash = "sha256-/SCmPpso/ERvSqfuim8HvxHTIf9FtO4uIJUGzs9ZmqI=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-eqoT9On/nGwJIbWug4RQVmibbsqbTRa5MzOoFXgGmxc=";
+  vendorHash = "sha256-Ky0zyRPmbIVBQfTxtvQnerPH0nMHBmYSVy2YI3gNsxE=";
 
   excludedPackages = [ "test/flake" ];
 
