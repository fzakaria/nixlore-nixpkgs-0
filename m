From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet-cli: modernize
Date: Sun, 26 Jul 2026 21:19:00 +0000
Message-ID: <546068.patch.ddd472414e17@nixpkgs.nixlore.dev>
In-Reply-To: <546068@nixpkgs.nixlore.dev>
References: <546068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546068/commits/ddd472414e1792c7f3888b4297c66a4759f88ed7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/si/silverbullet-cli/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet-cli/package.nix b/pkgs/by-name/si/silverbullet-cli/package.nix
index 4c76da2d8c11..ecf6dde3ef90 100644
--- a/pkgs/by-name/si/silverbullet-cli/package.nix
+++ b/pkgs/by-name/si/silverbullet-cli/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
+  versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "silverbullet-cli";
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "silverbulletmd";
     repo = "silverbullet";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-vHRLOYsFsQjpDu3mlbJxWq+P07JnHdO54myFb2Rm18s=";
   };
 
@@ -22,6 +22,7 @@ buildGoModule (finalAttrs: {
   env.CGO_ENABLED = 0;
 
   ldflags = [
+    "-s"
     "-X main.version=${finalAttrs.version}"
   ];
 
@@ -29,15 +30,15 @@ buildGoModule (finalAttrs: {
     mv $out/bin/cli $out/bin/silverbullet-cli
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "silverbullet-cli version";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
 
   meta = {
     changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
     description = "CLI for SilverBullet, an open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
     homepage = "https://silverbullet.md";
+    downloadPage = "https://github.com/silverbulletmd/silverbullet";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       aorith
