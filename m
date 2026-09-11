From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saucectl: modernize, fix darwin build
Date: Fri, 11 Sep 2026 01:13:56 +0000
Message-ID: <562062.patch.7ba62d8b1542@nixpkgs.nixlore.dev>
In-Reply-To: <562062@nixpkgs.nixlore.dev>
References: <562062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562062/commits/7ba62d8b15422246861eafe8e7fa48e40c18f913
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sa/saucectl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sa/saucectl/package.nix b/pkgs/by-name/sa/saucectl/package.nix
index 2bc35fa1a4ee..8d31c1bc8ddb 100644
--- a/pkgs/by-name/sa/saucectl/package.nix
+++ b/pkgs/by-name/sa/saucectl/package.nix
@@ -2,12 +2,16 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "saucectl";
   version = "0.214.0";
 
+  __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "saucelabs";
     repo = "saucectl";
@@ -24,6 +28,9 @@ buildGoModule (finalAttrs: {
 
   checkFlags = [ "-skip=^TestNewRequestWithContext$" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Command line interface for the Sauce Labs platform";
     changelog = "https://github.com/saucelabs/saucectl/releases/tag/v${finalAttrs.version}";
