From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] notation: switch to versionCheckHook
Date: Thu, 13 Nov 2025 15:04:38 +0000
Message-ID: <461273.patch.4e550ce0eb9f@nixpkgs.nixlore.dev>
In-Reply-To: <461273@nixpkgs.nixlore.dev>
References: <461273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461273/commits/4e550ce0eb9fe84901413569685b9e15dbda04ea
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notation/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/no/notation/package.nix b/pkgs/by-name/no/notation/package.nix
index 21cef5758c2b..74b6b09ca5e9 100644
--- a/pkgs/by-name/no/notation/package.nix
+++ b/pkgs/by-name/no/notation/package.nix
@@ -3,10 +3,11 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  testers,
 
   stdenv,
   buildPackages,
+
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -53,10 +54,11 @@ buildGoModule (finalAttrs: {
         --zsh <(${exe} completion zsh)
     '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "notation version";
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
 
   meta = {
     description = "CLI tool to sign and verify OCI artifacts and container images";
