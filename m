From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testkube: modernize
Date: Fri, 21 Aug 2026 00:41:32 +0000
Message-ID: <554876.patch.5dbe94e9391d@nixpkgs.nixlore.dev>
In-Reply-To: <554876@nixpkgs.nixlore.dev>
References: <554876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554876/commits/5dbe94e9391d6a15cf7485da129c0596ba34d339
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/te/testkube/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index 712552b7b7e3..afd5223cad1a 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -2,15 +2,19 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "testkube";
   version = "2.12.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "kubeshop";
     repo = "testkube";
-    rev = "${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-5nKlOpSkr5YkocbfSZ/Zx19X3QSucSZV2UoNUAi09dI=";
   };
 
@@ -25,6 +29,14 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/kubectl-testkube" ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
   meta = {
     description = "Kubernetes-native framework for test definition and execution";
     homepage = "https://github.com/kubeshop/testkube/";
