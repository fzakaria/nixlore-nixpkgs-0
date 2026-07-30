From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd-vault-plugin: modernize
Date: Thu, 30 Jul 2026 05:19:58 +0000
Message-ID: <547303.patch.3a19dc2e7706@nixpkgs.nixlore.dev>
In-Reply-To: <547303@nixpkgs.nixlore.dev>
References: <547303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547303/commits/3a19dc2e7706156cd1452bb644444866521844fc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ar/argocd-vault-plugin/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ar/argocd-vault-plugin/package.nix b/pkgs/by-name/ar/argocd-vault-plugin/package.nix
index fee0fc72c723..4029cfa7ae87 100644
--- a/pkgs/by-name/ar/argocd-vault-plugin/package.nix
+++ b/pkgs/by-name/ar/argocd-vault-plugin/package.nix
@@ -1,19 +1,20 @@
 {
+  lib,
   buildGoModule,
   fetchFromGitHub,
-  lib,
-  testers,
-  argocd-vault-plugin,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "argocd-vault-plugin";
   version = "1.18.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "argoproj-labs";
     repo = "argocd-vault-plugin";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rWNR4GVivuEprdX/xhwk/9SReeJ19UWDWx8Bf8z6CTI=";
   };
 
@@ -28,14 +29,10 @@ buildGoModule (finalAttrs: {
   # integration tests require filesystem and network access for credentials
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
   doInstallCheck = true;
 
-  passthru.tests.version = testers.testVersion {
-    package = argocd-vault-plugin;
-    command = "argocd-vault-plugin version";
-    version = "argocd-vault-plugin v${finalAttrs.version} (unknown) BuildDate: 1970-01-01T00:00:00Z";
-  };
-
   meta = {
     homepage = "https://argocd-vault-plugin.readthedocs.io";
     changelog = "https://github.com/argoproj-labs/argocd-vault-plugin/releases/tag/v${finalAttrs.version}";
